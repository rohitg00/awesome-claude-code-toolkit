---
name: clawguard
description: Audit AI agent infrastructure on disk - harness configs, MCP server definitions, and SKILL.md skills. Use when asked "what can my agent reach?", before installing a new skill or MCP server, or as a CI gate. Runs the zero-dependency ClawGuard scanner and explains its findings.
---

# ClawGuard

You are holding a security scanner for the agent stack itself. ClawGuard reads
configuration; it never executes what it scans.

## Run it

Preferred (installed globally):

```bash
clawguard --json
```

Fallback (no install):

```bash
npx -y github:ApatheticMioz/clawguard --json
```

Scan a specific project too:

```bash
clawguard --json --path /path/to/project
```

Drift gating (baseline + diff), useful in CI or pre-commit:

```bash
clawguard --save            # writes .clawguard-baseline.json
clawguard --diff            # exit 1 when a change introduced a finding
```

## Interpret the output

- `findings[]` — each has `rule` (CG001-CG016), `severity` (high|med|info),
  `harness`, `location`, `detail`.
- `meta.counts` — totals by severity. Exit code is 1 when any HIGH finding
  exists (unless you passed `--json` in a context where you handle codes).
- Rules are documented in the README table and at
  https://apatheticmioz.github.io/clawguard/#rules — every rule ships a `why`
  and a `fix`. Quote the fix, not just the alarm.

## How to behave

1. Run the scan. Do not ask the user to paste configs; read them yourself.
2. Summarize HIGH findings first, one line each: what, where, why it matters,
   the fix. MEDIUM/INFO only if asked or if they cluster.
3. Never auto-fix by rewriting the user's configs unasked; propose diffs.
4. When the user installs a new skill or MCP server, re-run and diff against
   `.clawguard-baseline.json` if present.
5. If the scanner itself is missing (air-gapped), say so; do not guess findings.

## Limits (say these out loud when relevant)

- ClawGuard audits configuration, not runtime behavior. It cannot tell you what
  the model will do, only what the agent can reach.
- CG008 (base64 blobs) can false-positive on long hex strings or minified
  assets; treat a hit as "look at this", not "this is malicious".
- A clean scan is not a secure agent. It is the absence of known configuration
  mistakes.