#!/usr/bin/env python3
"""Audit an OpenAPI 3.x / Swagger 2.0 spec for MCP readiness and agent context-window bloat.

Uses the same checks as the free ShipOfficial Studio readiness score
(https://shipofficial.dev/app/) and the same token estimate as the ShipOfficial
methodology (JSON size of each tool definition / 4):
https://shipofficial.dev/methodology/

Standard library only, except PyYAML for YAML specs. Nothing is uploaded anywhere.

Usage:
  python3 audit_openapi_for_mcp.py SPEC.(json|yaml|yml) [--budget 20] [--json] [--out report.md]
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import re
import sys
from pathlib import Path

BT = chr(96)
METHODS = ["get", "put", "post", "delete", "options", "head", "patch", "trace"]
NOISE = re.compile(
    r"webhook/handle|stripe|internal|admin|provision|ping|health|usage|debug|test|batch|bulk|multiple|image|layout|placeholder"
)
BUCKETS = [
    ("deprecated", re.compile(r"deprecated")),
    ("webhooks/callbacks", re.compile(r"webhook|callback")),
    ("admin/provisioning", re.compile(r"admin|provision|internal")),
    ("batch/bulk/import/export", re.compile(r"batch|bulk|import|export|multiple")),
    ("health/debug", re.compile(r"health|ping|debug|status_check|heartbeat")),
]


def code(s) -> str:
    return BT + str(s) + BT


def _yaml_loader(yaml):
    """SafeLoader that keeps scalars JSON-compatible: unquoted dates stay strings and only
    true/false (any case) are booleans, as in the YAML 1.2 / JSON data model OpenAPI uses."""

    class Loader(yaml.SafeLoader):
        pass

    Loader.yaml_implicit_resolvers = {
        ch: [(tag, rx) for tag, rx in resolvers if tag not in ("tag:yaml.org,2002:timestamp", "tag:yaml.org,2002:bool")]
        for ch, resolvers in yaml.SafeLoader.yaml_implicit_resolvers.items()
    }
    Loader.add_implicit_resolver(
        "tag:yaml.org,2002:bool",
        re.compile(r"^(?:true|True|TRUE|false|False|FALSE)$"),
        list("tTfF"),
    )
    return Loader


def _parse_yaml(text: str):
    try:
        import yaml  # type: ignore
    except ImportError:
        sys.exit("YAML spec detected but PyYAML is not installed. Run: pip install pyyaml  (or convert the spec to JSON)")
    try:
        return yaml.load(text, Loader=_yaml_loader(yaml))
    except yaml.YAMLError as e:
        sys.exit(f"Spec is neither valid JSON nor valid YAML: {str(e).splitlines()[0]}")


def find_cycle(doc):
    """Location of a container that contains itself, e.g. a YAML alias pointing back to an ancestor.

    YAML aliases are kept as shared objects by PyYAML, so a self-referencing alias makes a real
    cycle in the parsed document, and any walk over it that does not track visited containers
    never ends. Shared but non-cyclic aliases are fine: each container is checked once, so
    heavily shared ("billion laughs" style) documents stay linear. Returns None if there is no cycle.
    """
    WHITE, GREY, BLACK = 0, 1, 2
    state = {}
    # explicit stack of (container, location, leaving) frames, so deep documents do not hit recursion limits
    stack = [(doc, "", False)]
    while stack:
        node, where, leaving = stack.pop()
        if not isinstance(node, (dict, list)):
            continue
        if leaving:
            state[id(node)] = BLACK
            continue
        st = state.get(id(node), WHITE)
        if st == GREY:
            return where or "/"
        if st == BLACK:
            continue
        state[id(node)] = GREY
        stack.append((node, where, True))
        if isinstance(node, dict):
            for k, v in node.items():
                if isinstance(v, (dict, list)):
                    stack.append((v, f"{where}/{k}", False))
        else:
            for i, v in enumerate(node):
                if isinstance(v, (dict, list)):
                    stack.append((v, f"{where}/{i}", False))
    return None


# Contexts for the external-$ref walk. A context says what kind of OpenAPI object a node is, so a
# key such as "default", "example" or "x-rate-limit" is read as a keyword only where it is one,
# and as a name where the parent is a map of named objects.
C_ROOT = "root"                  # OpenAPI / Swagger root
C_MAP_PATH = "map_path"          # paths, webhooks, components.pathItems: path -> Path Item
C_PATH_ITEM = "path_item"
C_OPERATION = "operation"
C_LIST_PARAM = "list_param"      # parameters: [Parameter]
C_PARAM = "param"                # Parameter or Header Object
C_MAP_RESPONSE = "map_response"  # responses: status code / "default" -> Response
C_RESPONSE = "response"
C_MAP_MEDIA = "map_media"        # content: media type -> Media Type
C_MEDIA = "media"
C_MAP_EXAMPLE = "map_example"    # examples: name -> Example Object (or a Reference)
C_EXAMPLE = "example_object"
C_MAP_HEADER = "map_header"      # headers: name -> Header
C_MAP_LINK = "map_link"          # links: name -> Link
C_MAP_CALLBACK = "map_callback"  # callbacks: name -> Callback (map expression -> Path Item)
C_MAP_ENCODING = "map_encoding"  # encoding: property name -> Encoding
C_ENCODING = "encoding"
C_REQUEST_BODY = "request_body"
C_SCHEMA = "schema"
C_MAP_SCHEMA = "map_schema"      # properties, $defs, components.schemas, Swagger definitions, ...
C_LIST_SCHEMA = "list_schema"    # allOf, oneOf, anyOf, prefixItems
C_COMPONENTS = "components"
C_MAP_GENERIC = "map_generic"    # other maps of named objects (securitySchemes, Swagger parameters...)
C_LITERAL = "literal"            # sample data: example, default, const, enum, x-* values
C_ANY = "any"                    # unknown position: scan, and treat children as unknown too

_ROOT_KEYS = {"paths": C_MAP_PATH, "webhooks": C_MAP_PATH, "components": C_COMPONENTS,
              "definitions": C_MAP_SCHEMA, "parameters": C_MAP_GENERIC, "responses": C_MAP_RESPONSE}
_COMPONENT_KEYS = {"schemas": C_MAP_SCHEMA, "responses": C_MAP_RESPONSE, "parameters": C_MAP_GENERIC,
                   "examples": C_MAP_EXAMPLE, "requestBodies": C_MAP_GENERIC, "headers": C_MAP_HEADER,
                   "securitySchemes": C_MAP_GENERIC, "links": C_MAP_LINK, "callbacks": C_MAP_CALLBACK,
                   "pathItems": C_MAP_PATH}
_PATH_ITEM_KEYS = {**{m: C_OPERATION for m in METHODS}, "parameters": C_LIST_PARAM}
_OPERATION_KEYS = {"parameters": C_LIST_PARAM, "requestBody": C_REQUEST_BODY, "responses": C_MAP_RESPONSE,
                   "callbacks": C_MAP_CALLBACK}
_PARAM_KEYS = {"schema": C_SCHEMA, "content": C_MAP_MEDIA, "example": C_LITERAL, "examples": C_MAP_EXAMPLE}
_RESPONSE_KEYS = {"headers": C_MAP_HEADER, "content": C_MAP_MEDIA, "links": C_MAP_LINK,
                  "schema": C_SCHEMA, "examples": C_LITERAL}  # Swagger 2.0 response "examples" is sample data
_MEDIA_KEYS = {"schema": C_SCHEMA, "example": C_LITERAL, "examples": C_MAP_EXAMPLE, "encoding": C_MAP_ENCODING}
_REQUEST_BODY_KEYS = {"content": C_MAP_MEDIA}
_ENCODING_KEYS = {"headers": C_MAP_HEADER}
_SCHEMA_MAP_KEYS = {"properties", "patternProperties", "dependentSchemas", "definitions", "$defs",
                    "dependentRequired"}
_SCHEMA_LIST_KEYS = {"allOf", "oneOf", "anyOf", "prefixItems"}
_SCHEMA_KEYS = {"items", "additionalItems", "additionalProperties", "unevaluatedProperties", "unevaluatedItems",
                "not", "if", "then", "else", "contains", "propertyNames", "contentSchema"}
_SCHEMA_LITERAL_KEYS = {"example", "examples", "default", "const", "enum"}
_MAP_VALUES = {C_MAP_PATH: C_PATH_ITEM, C_MAP_RESPONSE: C_RESPONSE, C_MAP_MEDIA: C_MEDIA,
               C_MAP_EXAMPLE: C_EXAMPLE, C_MAP_HEADER: C_PARAM, C_MAP_CALLBACK: C_MAP_PATH,
               C_MAP_ENCODING: C_ENCODING, C_MAP_SCHEMA: C_SCHEMA, C_MAP_LINK: C_ANY, C_MAP_GENERIC: C_ANY}
_KEY_TABLES = {C_ROOT: _ROOT_KEYS, C_COMPONENTS: _COMPONENT_KEYS, C_PATH_ITEM: _PATH_ITEM_KEYS,
               C_OPERATION: _OPERATION_KEYS, C_PARAM: _PARAM_KEYS, C_RESPONSE: _RESPONSE_KEYS,
               C_MEDIA: _MEDIA_KEYS, C_REQUEST_BODY: _REQUEST_BODY_KEYS, C_ENCODING: _ENCODING_KEYS}


def _child_context(ctx: str, key: str, value) -> str:
    """Context of dict key 'key' (with its value) inside a node of context 'ctx'."""
    if ctx == C_LITERAL:
        return C_LITERAL
    if ctx in _MAP_VALUES:
        # Do not skip "x-" keys here: in a map of named objects the key is a name, and a header or
        # schema may be called "x-rate-limit". Scanning an extension stored beside the names can
        # only add a report, never hide one.
        return _MAP_VALUES[ctx]
    if ctx == C_EXAMPLE:
        return C_LITERAL if key == "value" or key.startswith("x-") else C_ANY
    if ctx == C_SCHEMA:
        if key in _SCHEMA_MAP_KEYS:
            return C_MAP_SCHEMA
        if key in _SCHEMA_LIST_KEYS:
            return C_LIST_SCHEMA
        if key in _SCHEMA_KEYS:
            return C_LIST_SCHEMA if key in ("items", "additionalItems") and isinstance(value, list) else C_SCHEMA
        if key in _SCHEMA_LITERAL_KEYS or key.startswith("x-"):
            return C_LITERAL
        return C_ANY
    table = _KEY_TABLES.get(ctx)
    if table is not None and key in table:
        return table[key]
    if key.startswith("x-"):
        return C_LITERAL
    return C_ANY


def external_refs(doc) -> list[str]:
    """Every $ref that points outside this document (another file or a URL), with its location.

    The walk is context-aware: it knows whether a node is the root, a map of named objects
    (paths, responses, components.schemas, headers, callbacks, links, encoding, examples, ...),
    a schema, an Example Object, or literal sample data. Literal data is not searched: example,
    default, const and enum values, schema examples, x-* extension values, Swagger 2.0 response
    examples, and the "value" of an Example Object. Names in a map of named objects are just
    names, so a response "default", a schema called "example" or a header "x-rate-limit" is
    still searched, and so is an examples-map entry called "value". Unknown positions are
    scanned too: when unsure, a $ref is reported rather than missed.
    Each container is scanned once per context, so shared YAML aliases stay fast, while an
    object reused both as sample data and as a schema is still checked where it is a schema.
    """
    found, seen = [], set()
    stack = [(doc, "", C_ROOT)]
    while stack:
        node, where, ctx = stack.pop()
        if ctx == C_LITERAL or not isinstance(node, (dict, list)):
            continue
        if (id(node), ctx) in seen:
            continue  # already scanned in this context (load() rejects cyclic documents before this)
        seen.add((id(node), ctx))
        if isinstance(node, list):
            if ctx == C_LIST_PARAM:
                item_ctx = C_PARAM
            elif ctx == C_LIST_SCHEMA:
                item_ctx = C_SCHEMA
            else:
                item_ctx = C_ANY
            for i, v in enumerate(node):
                stack.append((v, f"{where}/{i}", item_ctx))
            continue
        ref = node.get("$ref")
        if isinstance(ref, str) and not is_internal_ref(ref):
            found.append(f"{where or '/'}: {ref}")
        for k, v in node.items():
            stack.append((v, f"{where}/{k}", _child_context(ctx, str(k), v)))
    return sorted(found)


def load(path: Path):
    raw = path.read_bytes()
    text = raw.decode("utf-8-sig")
    stripped = text.lstrip()
    doc = None
    if stripped.startswith("{") or stripped.startswith("["):
        # A leading brace does not mean JSON: YAML flow mappings start with '{' too.
        try:
            doc = json.loads(text)
        except json.JSONDecodeError as e:
            try:
                import yaml  # type: ignore  # noqa: F401
            except ImportError:
                sys.exit(f"Spec starts with '{{' or '[' but is not valid JSON ({e.msg} at line {e.lineno}). "
                         "If it is flow-style YAML, install PyYAML: pip install pyyaml")
            doc = _parse_yaml(text)
    else:
        doc = _parse_yaml(text)
    if not isinstance(doc, dict):
        sys.exit("Spec is not an object.")
    if not (doc.get("openapi") or doc.get("swagger")):
        sys.exit("Missing 'openapi' (3.x) or 'swagger' (2.0) root field.")
    if not isinstance(doc.get("paths"), dict):
        sys.exit("Spec has no 'paths' object.")
    cyc = find_cycle(doc)
    if cyc is not None:
        sys.exit(f"Spec contains a circular reference: the value at '{cyc}' contains itself, "
                 "for example through a YAML alias that points back to an enclosing object or list. "
                 "Remove the cycle (inline or restructure that part) and run the audit again.")
    ext = external_refs(doc)
    if ext:
        shown = "; ".join(ext[:5]) + (f"; and {len(ext) - 5} more" if len(ext) > 5 else "")
        sys.exit(f"Spec uses {len(ext)} external $ref(s) to other files or URLs, which this audit does not follow "
                 f"({shown}). Bundle the spec into one file first (for example with redocly bundle) and audit the bundled file.")
    return doc, raw


def is_internal_ref(ref: str) -> bool:
    """True for a reference to this document: '#/...' pointer, '#' or '' (both mean the whole current document)."""
    return ref == "" or ref.startswith("#")


def resolve(doc, obj, seen=None):
    seen = seen or set()
    while isinstance(obj, dict) and isinstance(obj.get("$ref"), str):
        ref = obj["$ref"]
        if ref in ("", "#"):
            # Empty URI reference (or '#') = the current document itself (RFC 3986, sections 4.4 and 5.4).
            if ref in seen:
                return {}
            seen.add(ref)
            obj = doc
            continue
        if not ref.startswith("#/") or ref in seen:
            return {}
        seen.add(ref)
        cur = doc
        for part in ref[2:].split("/"):
            part = part.replace("~1", "/").replace("~0", "~")
            cur = cur.get(part) if isinstance(cur, dict) else None
            if cur is None:
                return {}
        obj = cur
    return obj if isinstance(obj, dict) else {}


def snake(s: str) -> str:
    s = re.sub(r"([a-z0-9])([A-Z])", r"\1_\2", str(s))
    s = re.sub(r"[^A-Za-z0-9]+", "_", s).strip("_").lower()
    return re.sub(r"_+", "_", s)


def slugify(s: str) -> str:
    return re.sub(r"-+", "-", re.sub(r"[^a-z0-9]+", "-", s.lower())).strip("-")


def simplify(doc, schema, depth=0, _path=frozenset()):
    if not isinstance(schema, dict):
        return {"type": "string"}
    schema = resolve(doc, schema)
    if not schema:
        return {"type": "string"}
    if id(schema) in _path:
        return {"type": "object"}  # cycle (e.g. an allOf that refers back to itself)
    if isinstance(schema.get("allOf"), list):
        merged = {"type": "object", "properties": {}, "required": []}
        for sub in schema["allOf"]:
            ss = simplify(doc, sub, depth + 1, _path | {id(schema)})
            if isinstance(ss.get("properties"), dict):
                merged["properties"].update(ss["properties"])
            if isinstance(ss.get("required"), list):
                merged["required"].extend(ss["required"])
        # Properties and required declared beside the allOf belong to the same schema: keep them too.
        if isinstance(schema.get("properties"), dict):
            merged["properties"].update({k: simplify(doc, v, depth + 1, _path | {id(schema)})
                                         for k, v in list(schema["properties"].items())[:25]})
        if isinstance(schema.get("required"), list):
            merged["required"].extend(schema["required"][:25])
        merged["required"] = list(dict.fromkeys(merged["required"]))
        if not merged["required"]:
            del merged["required"]
        if schema.get("description"):
            merged["description"] = re.sub(r"\s+", " ", str(schema["description"])).strip()[:200]
        return merged
    out = {}
    if schema.get("type"):
        out["type"] = schema["type"]
    elif schema.get("properties"):
        out["type"] = "object"
    elif schema.get("items"):
        out["type"] = "array"
    else:
        out["type"] = "string"
    if schema.get("description"):
        out["description"] = re.sub(r"\s+", " ", str(schema["description"])).strip()[:200]
    if schema.get("format"):
        out["format"] = schema["format"]
    if isinstance(schema.get("enum"), list) and len(schema["enum"]) <= 30:
        out["enum"] = schema["enum"]
    if depth > 4:
        return {"type": "object"}
    if schema.get("type") == "array" and schema.get("items") is not None:
        out["items"] = simplify(doc, schema["items"], depth + 1)
    props = schema.get("properties")
    if out.get("type") == "object" and isinstance(props, dict):
        out["properties"] = {k: simplify(doc, v, depth + 1) for k, v in list(props.items())[:25]}
        if isinstance(schema.get("required"), list) and schema["required"]:
            out["required"] = schema["required"][:25]
    return out


def base_url(doc) -> str:
    servers = doc.get("servers")
    if isinstance(servers, list) and servers and isinstance(servers[0], dict) and servers[0].get("url"):
        return str(servers[0]["url"]).rstrip("/")
    if doc.get("host"):
        schemes = doc.get("schemes")
        scheme = schemes[0] if isinstance(schemes, list) and schemes else "https"
        bp = str(doc.get("basePath") or "").rstrip("/")
        return f"{scheme}://{doc['host']}{bp}"
    return "https://api.example.com"


def js_round(x: float) -> int:
    return int(math.floor(x + 0.5))


def tool_name(prefix, method, path, opid):
    # Same naming as 'mcpgen inspect': derived from the operationId, else from method + path.
    if opid and snake(opid):
        return snake(opid)[:60]
    segs = [snake(re.sub(r"[{}]", "", s)) for s in str(path).split("/") if s]
    return "_".join([method] + [s for s in segs if s])[:60]


def operations(doc, prefix):
    ops, used = [], set()
    for path, item_raw in (doc.get("paths") or {}).items():
        item = resolve(doc, item_raw)
        path_params = item.get("parameters") if isinstance(item.get("parameters"), list) else []
        for m in METHODS:
            op = item.get(m)
            if not isinstance(op, dict):
                continue
            opid = op.get("operationId")
            name = tool_name(prefix, m, path, opid)
            i, base = 2, name
            while name in used:
                name = base[:52] + "_" + str(i)
                i += 1
            used.add(name)
            tier = "read" if m == "get" else ("destructive" if m == "delete" else "write")
            props, required = {}, []
            body_schema = None
            plist = op.get("parameters") if isinstance(op.get("parameters"), list) else []
            # An operation-level parameter overrides a path-level parameter with the same name and
            # location (OpenAPI), so keep only the effective one, including its "required" flag.
            effective = {}
            for p_raw in list(path_params) + plist:
                p = resolve(doc, p_raw)
                key = (str(p.get("name")), p.get("in"))
                if key in effective and any(p_raw is q for q in plist):
                    effective[key] = p
                elif key not in effective:
                    effective[key] = p
            for p in effective.values():
                if not p.get("name") or p.get("in") in ("header", "cookie"):
                    continue
                if p.get("in") == "body" and p.get("schema"):
                    body_schema = p["schema"]
                    continue
                arg = snake(p["name"])
                sch = simplify(doc, p["schema"]) if p.get("schema") else {"type": p.get("type", "string")}
                if p.get("description") and not sch.get("description"):
                    sch["description"] = re.sub(r"\s+", " ", str(p["description"])).strip()[:180]
                props[arg] = sch
                if p.get("required") or p.get("in") == "path":
                    required.append(arg)
            rb = op.get("requestBody")
            if isinstance(rb, dict) and body_schema is None:
                rb = resolve(doc, rb)
                content = rb.get("content") or {}
                jc = content.get("application/json") or content.get("*/*")
                if isinstance(jc, dict) and jc.get("schema"):
                    body_schema = jc["schema"]
            if body_schema is not None:
                bs = simplify(doc, body_schema)

                def nested_body_key():
                    # First free name among body, request_body, request_request_body, ...
                    key = "body"
                    while key in props:
                        key = "request_" + key
                    return key

                if bs.get("type") == "object" and isinstance(bs.get("properties"), dict) and len(bs["properties"]) <= 12:
                    names = [snake(fk) for fk in bs["properties"]]
                    if len(set(names)) != len(names) or any(n in props for n in names):
                        # A body field has the same name as a path/query parameter, or two body fields
                        # normalize to the same argument name (fooBar and foo_bar): keep the body nested
                        # so no schema is overwritten in the token estimate.
                        props[nested_body_key()] = bs
                    else:
                        for fk, fv in bs["properties"].items():
                            props[snake(fk)] = fv
                        for rq in bs.get("required") or []:
                            required.append(snake(rq))
                else:
                    props[nested_body_key()] = bs
            summary = op.get("summary") or ""
            desc = re.sub(r"\s+", " ", str(summary or op.get("description") or f"{m.upper()} {path}")).strip()[:260]
            input_schema = {"type": "object", "properties": props}
            if required:
                input_schema["required"] = list(dict.fromkeys(required))
            ops.append({
                "method": m, "path": path, "operationId": opid, "name": name, "tier": tier,
                "summary": summary, "description": str(desc), "deprecated": bool(op.get("deprecated")),
                "inputSchema": input_schema,
                "annotations": {"readOnlyHint": tier == "read", "destructiveHint": tier == "destructive",
                                "idempotentHint": m in ("get", "put", "delete"), "openWorldHint": True},
                "_text": f"{opid or ''} {summary} {path}".lower(),
            })
    return ops


def heuristic(o) -> float:
    s = {"get": 3, "post": 1.5, "put": 1, "patch": 1, "delete": 0.3}.get(o["method"], 0)
    tl = o["_text"]
    if re.search(r"\b(list|search|find|query|all)\b|getlist|getall", tl):
        s += 1.5
    if o["path"].count("{") == 1 and o["method"] == "get":
        s += 1
    if o["deprecated"]:
        s -= 5
    if NOISE.search(tl):
        s -= 2
    if o["path"].count("/") > 6:
        s -= 0.5
    documented = o["summary"] or (o["description"] and o["description"] != f"{o['method'].upper()} {o['path']}")
    if not documented:
        s -= 0.7
    return s


def tool_def(o, curated=False):
    d = re.sub(r"\s+", " ", o["description"]).strip()
    if curated:
        d = d[:110]
    t = {"name": o["name"], "description": d, "inputSchema": o["inputSchema"]}
    if curated:
        t["annotations"] = o["annotations"]
    return t


def size(t) -> int:
    return len(json.dumps(t, ensure_ascii=False, separators=(",", ":")))


def tokens(chars: int) -> int:
    return round(chars / 4)


def readiness(doc, ops, raw_bytes):
    checks = []
    total = len(ops) or 1
    ver = str(doc.get("openapi") or doc.get("swagger") or "")
    oas3 = ver.startswith("3.")
    checks.append(("OpenAPI 3.x specification", 15 if oas3 else 10, 15, f"OpenAPI {ver}" if oas3 else f"Swagger {ver} (supported, OpenAPI 3.x recommended)"))
    b = base_url(doc)
    has_b = b != "https://api.example.com" and bool(re.match(r"^https?://", b))
    checks.append(("Explicit server base URL", 15 if has_b else 0, 15, b if has_b else "No servers[0].url or host declared"))
    schemes = ((doc.get("components") or {}).get("securitySchemes")) or doc.get("securityDefinitions") or {}
    has_auth = len(schemes) > 0
    checks.append(("Security schemes declared", 15 if has_auth else 5, 15, ", ".join(schemes) if has_auth else "None declared (Studio defaults to bearer passthrough)"))
    with_desc = sum(1 for o in ops if o["description"] and len(o["description"]) > 15 and not o["description"].startswith(o["method"].upper() + " /"))
    ratio = with_desc / total
    checks.append(("Operation summaries & descriptions", js_round(ratio * 20), 20, f"{with_desc} of {len(ops)} operations documented ({js_round(ratio * 100)}%)"))
    reads = sum(1 for o in ops if o["tier"] == "read")
    tiers = f"{reads} read / {sum(1 for o in ops if o['tier'] == 'write')} write / {sum(1 for o in ops if o['tier'] == 'destructive')} destructive"
    checks.append(("Read-only operations available", 15 if reads else 0, 15, tiers))
    with_params = sum(1 for o in ops if o["inputSchema"]["properties"])
    pr = with_params / total
    checks.append(("Typed parameter & body schemas", min(10, js_round(pr * 12)), 10, f"{with_params} of {len(ops)} operations have typed inputs"))
    compact = len(ops) <= 250 and raw_bytes <= 5 * 1024 * 1024
    checks.append(("Agent context & spec size budget", 10 if compact else 5, 10, f"{len(ops)} operations, {round(raw_bytes / 1024)} KB spec"))
    score = sum(c[1] for c in checks)
    grade = "A" if score >= 85 else "B" if score >= 70 else "C" if score >= 55 else "D"
    return score, grade, checks


def auth_report(doc):
    schemes = ((doc.get("components") or {}).get("securitySchemes")) or doc.get("securityDefinitions") or {}
    out = []
    for name, raw in schemes.items():
        s = resolve(doc, raw)
        t = s.get("type")
        if t == "http":
            kind = f"http {s.get('scheme', '')}".strip()
        elif t == "apiKey":
            kind = f"apiKey in {s.get('in', '?')} '{s.get('name', '')}'"
        elif t == "oauth2":
            flows = ", ".join((s.get("flows") or {}).keys()) or "flows"
            kind = f"oauth2 ({flows})"
        elif t == "openIdConnect":
            kind = "openIdConnect"
        else:
            kind = str(t)
        out.append({"name": name, "kind": kind})
    return out


def audit(path: Path, budget: int):
    doc, raw = load(path)
    raw_bytes = len(raw)
    title = str((doc.get("info") or {}).get("title") or "API").strip()
    prefix = snake(slugify(title))[:18] or "api"
    ops = operations(doc, prefix)
    score, grade, checks = readiness(doc, ops, raw_bytes)
    naive_chars = sum(size(tool_def(o)) for o in ops)
    ranked = sorted(ops, key=heuristic, reverse=True)
    picked = [o for o in ranked if heuristic(o) > 0][:budget]
    cur_chars = sum(size(tool_def(o, curated=True)) for o in picked)
    buckets = {}
    for o in ops:
        label = "deprecated" if o["deprecated"] else None
        for bname, rx in BUCKETS:
            if label:
                break
            if rx.search(o["_text"]):
                label = bname
        if label:
            buckets[label] = buckets.get(label, 0) + 1
    biggest = sorted(ops, key=lambda o: size(tool_def(o)), reverse=True)[:5]
    return {
        "spec": str(path),
        "sha256": hashlib.sha256(raw).hexdigest(),  # the bytes that were audited, not a second read
        "title": title,
        "version": str((doc.get("info") or {}).get("version") or ""),
        "spec_version": str(doc.get("openapi") or doc.get("swagger")),
        "base_url": base_url(doc),
        "spec_bytes": raw_bytes,
        "operations": len(ops),
        "by_tier": {t: sum(1 for o in ops if o["tier"] == t) for t in ("read", "write", "destructive")},
        "readiness": {"score": score, "grade": grade, "checks": [{"label": c[0], "points": c[1], "max": c[2], "detail": c[3]} for c in checks]},
        "auth_schemes": auth_report(doc),
        "naive": {"tools": len(ops), "definition_chars": naive_chars, "est_tokens": tokens(naive_chars),
                  "avg_tokens_per_tool": round(naive_chars / 4 / len(ops), 1) if ops else 0},
        "curated_draft": {"budget": budget, "tools": len(picked), "definition_chars": cur_chars, "est_tokens": tokens(cur_chars),
                          "avg_tokens_per_tool": round(cur_chars / 4 / len(picked), 1) if picked else 0,
                          "reduction_pct": round(100 * (1 - cur_chars / naive_chars), 1) if naive_chars else 0,
                          "selection": [{"tool": o["name"], "op": f"{o['method'].upper()} {o['path']}", "tier": o["tier"], "score": heuristic(o)} for o in picked]},
        "noise_buckets": buckets,
        "largest_naive_tools": [{"tool": o["name"], "chars": size(tool_def(o)), "est_tokens": tokens(size(tool_def(o)))} for o in biggest],
    }


_MD_SPECIAL = re.compile(r"([\\`*_{}\[\]()#+\-.!|<>~&])")


def md_text(v) -> str:
    """Spec-derived text as plain Markdown text: one line, with Markdown and HTML characters escaped."""
    one_line = re.sub(r"\s+", " ", str(v)).strip()
    return _MD_SPECIAL.sub(r"\\\1", one_line)


def md_code(v) -> str:
    """Spec-derived text inside a code span, using a backtick fence longer than any run inside it."""
    one_line = re.sub(r"\s+", " ", str(v)).strip().replace("|", "\\|")
    longest = max((len(m) for m in re.findall(r"`+", one_line)), default=0)
    fence = "`" * (longest + 1)
    pad = " " if one_line.startswith("`") or one_line.endswith("`") else ""
    return f"{fence}{pad}{one_line}{pad}{fence}"


def markdown(r) -> str:
    n, c = r["naive"], r["curated_draft"]
    t = r["by_tier"]
    L = [f"# MCP readiness audit: {md_text(r['title'])} {md_text(r['version'])}".rstrip(), ""]
    L.append(f"- Spec: {md_code(r['spec'])} (sha256 {code(r['sha256'][:16] + '...')}, {round(r['spec_bytes'] / 1024)} KB, {md_text(r['spec_version'])})")
    L.append(f"- Base URL: {md_code(r['base_url'])}")
    L.append(f"- Operations: **{r['operations']}** ({t['read']} read / {t['write']} write / {t['destructive']} destructive by HTTP method)")
    L.append(f"- Studio readiness score: **{r['readiness']['score']}/100 (grade {r['readiness']['grade']})**")
    L += ["", "| Readiness check | Points | Detail |", "|---|---|---|"]
    for ch in r["readiness"]["checks"]:
        L.append(f"| {ch['label']} | {ch['points']}/{ch['max']} | {md_text(ch['detail'])} |")
    L += ["", "## Auth schemes"]
    if r["auth_schemes"]:
        for a in r["auth_schemes"]:
            L.append(f"- {md_code(a['name'])}: {md_text(a['kind'])}")
    else:
        L.append("- None declared in the spec. Confirm how the API authenticates before generating a server.")
    if any(a["kind"].startswith("oauth2") for a in r["auth_schemes"]):
        L.append("- OAuth2 found: plan how the MCP client or server obtains and refreshes access tokens; do not add token exchange as extra tools.")
    if any("query" in a["kind"] for a in r["auth_schemes"]):
        L.append("- API key in the query string: make sure keys are never echoed in tool results or logs.")
    L += ["", "## Context-window cost (tool definitions sent to the model)", "",
          "| | Tools | Definition size | Est. tokens | Avg tokens/tool |", "|---|---|---|---|---|"]
    L.append(f"| Naive: every operation as a tool | {n['tools']} | {n['definition_chars'] / 1024:.1f} KB | ~{n['est_tokens']:,} | ~{n['avg_tokens_per_tool']} |")
    L.append(f"| Curated draft: top {c['budget']} by the ShipOfficial heuristic | {c['tools']} | {c['definition_chars'] / 1024:.1f} KB | ~{c['est_tokens']:,} | ~{c['avg_tokens_per_tool']} |")
    L.append("")
    L.append(f"Estimated reduction: **{c['reduction_pct']}%**. Tokens are estimated as characters/4. Both rows are estimates from simplified schemas: the naive row is not a FastMCP run, and the curated draft is a heuristic first pass (descriptions cut to 110 characters), not a final curated build.")
    if r["noise_buckets"]:
        L += ["", "Operations that are often noise for agents: " + ", ".join(f"{k} {v}" for k, v in sorted(r["noise_buckets"].items())) + "."]
    if r["largest_naive_tools"]:
        L += ["", "Largest naive tool definitions: " + ", ".join(f"{md_code(x['tool'])} (~{x['est_tokens']} tokens)" for x in r["largest_naive_tools"]) + "."]
    L += ["", f"## Curated draft selection ({c['tools']} tools)", "", "| Tool | Operation | Tier | Heuristic |", "|---|---|---|---|"]
    for s in c["selection"]:
        L.append(f"| {md_code(s['tool'])} | {md_text(s['op'])} | {s['tier']} | {s['score']} |")
    L += ["", "Next: review this selection with the user, then generate the server with mcpgen or the free Studio at https://shipofficial.dev/app/."]
    return "\n".join(L) + "\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("spec", type=Path)
    ap.add_argument("--budget", type=int, default=20, help="max tools in the curated draft (default 20)")
    ap.add_argument("--json", action="store_true", help="print JSON instead of Markdown")
    ap.add_argument("--out", type=Path, help="also write the Markdown report to this file")
    a = ap.parse_args()
    if a.budget < 0:
        ap.error("--budget must be 0 or more")
    if a.out is not None:
        try:
            same = a.out.exists() and a.spec.exists() and a.out.samefile(a.spec)
        except OSError:
            same = False
        if same or a.out.resolve() == a.spec.resolve():
            ap.error(f"--out {a.out} is the input spec {a.spec}; refusing to overwrite it")
    r = audit(a.spec, a.budget)
    md = markdown(r)
    if a.out:
        a.out.write_text(md, encoding="utf-8")
    out_text = json.dumps(r, indent=1, ensure_ascii=False) if a.json else md
    try:
        print(out_text)
    except UnicodeEncodeError:
        # Non-UTF-8 stdout (e.g. ASCII locale): still emit the report as UTF-8 bytes.
        sys.stdout.flush()
        sys.stdout.buffer.write(out_text.encode("utf-8"))
        sys.stdout.buffer.flush()


if __name__ == "__main__":
    main()

