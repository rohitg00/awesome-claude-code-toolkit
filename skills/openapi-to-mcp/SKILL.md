---
name: openapi-to-mcp
description: "Audit an OpenAPI 3.0/3.1 or Swagger 2.0 spec for MCP readiness and agent context-window bloat (tool count, estimated tool-definition tokens, auth schemes, Studio readiness score), choose a curated tool set of about 20 task-shaped tools, and generate a read-only-by-default MCP server with mcpgen or the free ShipOfficial Studio. Also covers connecting the 7 live ShipOfficial demo MCP servers. Use when the user wants to turn an API or OpenAPI spec into an MCP server, asks why an MCP server uses too much context, or wants to compare naive OpenAPI-to-MCP conversion with a curated server."
license: MIT
compatibility: "Needs Python 3.9+ to run the bundled audit script (PyYAML only for YAML specs). Generating a server needs mcpgen (Python 3.11+) or a browser for https://shipofficial.dev/app/."
metadata:
  author: ShipOfficial
  version: "1.0.0"
  homepage: "https://shipofficial.dev"
---

# OpenAPI to curated MCP server

Every tool an MCP server exposes is sent to the model as part of its context. Turning every
operation in a large OpenAPI spec into a tool ("naive" conversion) can cost tens of thousands
of tokens before the agent does any work, and it mixes admin, webhook, batch and deprecated
operations in with the ones agents actually need. This skill walks an agent through
ShipOfficial's approach: measure the cost, pick a small set of task-shaped tools, annotate
them for safety, and generate a server that starts read-only.

ShipOfficial is a self-serve product: the browser Studio at https://shipofficial.dev/app/ is
free to preview and export, and hosting is a paid self-serve plan (https://shipofficial.dev/pricing/).
There is no done-for-you service involved in this skill.

## When to use

- The user has an OpenAPI or Swagger spec (file or URL) and wants an MCP server for it.
- The user says an MCP server is slow, expensive, or "uses too much context", or asks how many tools an MCP server should expose.
- The user wants to review which operations of an API should become MCP tools.
- The user wants to try a working curated MCP server before building one (see "Demo servers").

## Step 1: get the spec

- Accept a local file (JSON or YAML) or download a URL with `curl -sL <url> -o spec.json`.
  Before downloading, check that `spec.json` does not already exist in the working directory
  (`curl -o` overwrites it without asking); if it does, download to a new name instead.
- Confirm it is OpenAPI 3.x (`openapi: 3.x`) or Swagger 2.0 (`swagger: "2.0"`). Anything else is out of scope; say so.
- Record the spec's sha256 if the user wants a reproducible report.

## Step 2: audit it (bundled script)

```
python3 <skill-dir>/scripts/audit_openapi_for_mcp.py spec.json            # Markdown report
python3 <skill-dir>/scripts/audit_openapi_for_mcp.py spec.yaml --json     # machine-readable
python3 <skill-dir>/scripts/audit_openapi_for_mcp.py spec.json --budget 15 --out audit.md
```

`--out` must name a different file from the spec; the script refuses to overwrite the input.
Specs that use `$ref` to other files or URLs are rejected with a message: bundle them into one
file first (for example `redocly bundle`), because the script does not follow external references.

The script runs locally and uploads nothing. It reports:

1. **Studio readiness score (0-100, grade A-D).** The same 7 static checks as the free Studio:
   OpenAPI 3.x, explicit base URL, declared security schemes, documented operations, read-only
   operations available, typed inputs, and spec size / operation count. On the 7 ShipOfficial
   demo specs it matches the Studio's per-check points.
2. **Tool count and tiers.** Operations by HTTP method: GET = read, DELETE = destructive, others = write.
3. **Context-window cost.** JSON size of the tool definitions divided by 4 as the token estimate
   (the ShipOfficial methodology), for (a) naive conversion, every operation as a tool, and
   (b) a curated draft of up to `--budget` tools (default 20) ranked by the mcpgen heuristic:
   reads, list/search and get-by-id operations rank higher; deprecated, admin, webhook, health,
   batch/bulk and undocumented operations rank lower.
4. **Auth schemes** from `securitySchemes` / `securityDefinitions`, with notes for OAuth2 and query-string API keys.
5. **Noise buckets** and the largest naive tool definitions.

Be honest about precision: both token rows are estimates from simplified schemas. The naive row
is not a FastMCP run, and the curated draft is a heuristic first pass, not the final build.
For reference, ShipOfficial's published benchmark measured Billbee's 88 operations at 388.5 KB
naive (FastMCP) vs 17.7 KB for the curated 21-tool server (https://shipofficial.dev/methodology/).

## Step 3: review the tool selection with the user

- Start from the curated draft. Aim for roughly 15-25 tools unless the user has a reason for more.
- Prefer tools shaped like user tasks (find an order by its external number, list unpaid invoices)
  over one tool per endpoint. Merge near-duplicates.
- Keep writes only if the user needs them, and mark destructive tools (delete, cancel, refund,
  money movement) clearly.
- Drop admin, provisioning, webhook-receiver, health/debug, batch and deprecated operations unless asked.
- Show the user the proposed list and the estimated token change before generating anything.

## Step 4: generate the server

**Option A: mcpgen (open source, MIT, runs locally)**

```
pip install "mcpgen @ git+https://github.com/shipofficial/mcpgen"
mcpgen inspect spec.json --name my-api-mcp --scaffold curation.yaml --max-tools 20
# edit curation.yaml: tool names, descriptions, auth env vars, hidden params
# a tool's tier comes from its annotations, not from the scaffold's `tier` field: to mark a
# write tool as destructive set `annotations: {destructive: true}` on it (and `read_only: false`)
# keep `name: my-api-mcp`; it becomes the package name and the executable that uvx runs
mcpgen generate --spec spec.json --curation curation.yaml --out ./my-api-mcp
python harness/run.py --server-dir ./my-api-mcp --spec spec.json --out ./reports   # from a mcpgen checkout
```

mcpgen copies a manifest-driven runtime into the output: stdio and Streamable HTTP, read-only by
default (write tools need `<PREFIX>_ENABLE_WRITES=1`, destructive tools also
`<PREFIX>_ENABLE_DESTRUCTIVE=1`), and every tool carries MCP safety annotations. The harness
tests the server over MCP against a mock API built from the spec. mcpgen is not on PyPI yet, so
install it from GitHub.

**Option B: ShipOfficial Studio (browser, free)**

Open https://shipofficial.dev/app/, paste or upload the spec (it is parsed in the browser),
pick and tune tools, check the readiness score, and download the MIT Python repo ZIP free
(up to 20 tools on the free plan). Hosted Streamable HTTP endpoints and spec-drift monitoring
are paid self-serve plans; see https://shipofficial.dev/pricing/. Do not start a checkout or
enter payment details on the user's behalf.

## Step 5: connect and verify

```
{
  "mcpServers": {
    "my-api": {
      "command": "uvx",
      "args": ["--from", "./my-api-mcp", "my-api-mcp"],
      "env": { "<credential env var from the generated server>": "<set by the user in their own config>" }
    }
  }
}
```

The credential variable name is the one the generated server reads: use the name set in
`curation.yaml` (an explicit `auth` entry, or `<ENV_PREFIX>_...` derived from `env_prefix` and the
security scheme, for example `VENDOR_X_API_KEY`), and check it in the generated server's README.

Never ask the user to paste secrets into the chat. Ask them to put credentials in their client
config or environment. After connecting, list the tools and confirm the exposed count matches the read-only tools in
the curated selection, because write and destructive tools stay hidden by default. If the user
approved write tools, enable them (`<PREFIX>_ENABLE_WRITES=1`, plus `<PREFIX>_ENABLE_DESTRUCTIVE=1`
for destructive tools) and check that exactly the approved ones appear. Also compare tool names,
not just the count, with the approved selection.

## Demo servers

Seven free, unofficial ShipOfficial demo servers, built with mcpgen from public specs, are live
as remote Streamable HTTP endpoints. They answer `initialize` and `tools/list` without
credentials; calling the vendor API needs the user's own vendor credentials, sent as
`X-Upstream-*` request headers. All are read-only by default.

Those headers go to ShipOfficial's server, which forwards them to the vendor and does not store or
log them. Tell the user this before they add a credential, suggest a sandbox or limited-scope key
where the vendor offers one, and for production keys suggest running the open-source server
themselves (https://github.com/shipofficial).

| Demo | Endpoint | Credential header(s) | Skill |
|---|---|---|---|
| Billbee | https://mcp.shipofficial.dev/billbee/mcp | `X-Upstream-Billbee-Username`, `X-Upstream-Billbee-Api-Password`, `X-Upstream-Billbee-Api-Key` | [`skills/billbee-mcp`](https://github.com/shipofficial/skills/blob/main/skills/billbee-mcp/SKILL.md) |
| Printful | https://mcp.shipofficial.dev/printful/mcp | `X-Upstream-Printful-Api-Token` | [`skills/printful-mcp`](https://github.com/shipofficial/skills/blob/main/skills/printful-mcp/SKILL.md) |
| Column | https://mcp.shipofficial.dev/column/mcp | `X-Upstream-Column-Api-Key` | [`skills/column-mcp`](https://github.com/shipofficial/skills/blob/main/skills/column-mcp/SKILL.md) |
| Flutterwave | https://mcp.shipofficial.dev/flutterwave/mcp | `X-Upstream-Flutterwave-Secret-Key` | [`skills/flutterwave-mcp`](https://github.com/shipofficial/skills/blob/main/skills/flutterwave-mcp/SKILL.md) |
| Increase | https://mcp.shipofficial.dev/increase/mcp | `X-Upstream-Increase-Api-Key` | [`skills/increase-mcp`](https://github.com/shipofficial/skills/blob/main/skills/increase-mcp/SKILL.md) |
| sevDesk | https://mcp.shipofficial.dev/sevdesk/mcp | `X-Upstream-Sevdesk-Api-Token` | [`skills/sevdesk-mcp`](https://github.com/shipofficial/skills/blob/main/skills/sevdesk-mcp/SKILL.md) |
| Together AI | https://mcp.shipofficial.dev/together/mcp | `X-Upstream-Together-Api-Key` | [`skills/together-mcp`](https://github.com/shipofficial/skills/blob/main/skills/together-mcp/SKILL.md) |

Example (Claude Code): `claude mcp add --transport http column https://mcp.shipofficial.dev/column/mcp`,
then add the credential header in the client config as shown in the vendor skill (linked in the
table; the vendor skills live in https://github.com/shipofficial/skills and are not bundled with
every copy of this skill).
Details and scorecards: https://shipofficial.dev/demos/.

These demos are unofficial and not affiliated with or endorsed by the vendors.

## References

- Methodology and token measurement: https://shipofficial.dev/methodology/
- Check whether an API already has an official MCP server: https://shipofficial.dev/check/
- mcpgen source: https://github.com/shipofficial/mcpgen
- Bundled script: `scripts/audit_openapi_for_mcp.py`

