---
name: llm-budget-guard
description: Guard LLM spend locally before an agent burns budget — estimate token/USD cost across major models plus free-tier alternatives, health-check any OpenAI-compatible endpoint (latency, status, model list), record spend in a local SQLite ledger, and enforce a hard daily USD cap that fails closed (non-zero exit) when exceeded. Use before expensive agent runs, when choosing a cheaper or free model, when testing a free-tier endpoint, or when a user sets a daily budget.
license: MIT
---

# llm-budget-guard — Local-First LLM Cost Guard for AI Agents

Estimate, check, and cap LLM spend on the user's own machine. Zero
dependencies (Python 3.9+ stdlib only), no telemetry, no uploads. The only
network call is to an endpoint the user explicitly asks you to check.

## Install

```bash
npx skills add chaladshop/llm-budget-guard
```

Or run the CLI directly from the repo root — it is a single file:

```bash
python3 llm_budget_guard.py --help
# optional: pip install .   # installs the `llm-budget-guard` command
```

## Commands

### 1. `estimate` — what will this cost, and is there a free route?

```bash
python3 llm_budget_guard.py estimate --file prompt.txt --output-tokens 2000
python3 llm_budget_guard.py estimate --input-tokens 50000 --output-tokens 10000 --json
python3 llm_budget_guard.py estimate --text "summarize this repo" --model sonnet --model gemini-2.5-flash-free
```

Prints every major model (Claude, GPT, Gemini, Grok, DeepSeek, Llama)
cheapest-first, including $0 free-tier/local alternatives (Google AI Studio
free tier, Groq free tier, OpenRouter `:free` models, Ollama local).
Token counts from text are a heuristic (~±20%); pass `--input-tokens` when
exact counts are known. Prices are a list-price snapshot — say so, and tell
the user to verify with the provider before billing decisions.

### 2. `check-endpoint` — is this (free-tier) endpoint actually alive?

```bash
python3 llm_budget_guard.py check-endpoint https://generativelanguage.googleapis.com/v1beta/openai --api-key-env GEMINI_API_KEY
python3 llm_budget_guard.py check-endpoint http://localhost:11434/v1   # Ollama
python3 llm_budget_guard.py check-endpoint https://api.groq.com/openai/v1 --api-key-env GROQ_API_KEY --json
```

GETs `<base>/v1/models` and reports HTTP status, latency in ms, and the
model ids returned. Exit 0 = healthy 2xx, exit 1 = unhealthy/unreachable.
The API key is read from the named environment variable only — never ask
the user to paste a key into chat, never print or store one.

### 3. `guard` — hard daily cap, fail-closed

```bash
# Before an expensive run: check only, record nothing.
python3 llm_budget_guard.py guard --cap 5.00 --model claude-sonnet-4-5 \
  --input-tokens 200000 --output-tokens 20000 --check-only

# After a call: record actual spend (priced from the model, or --cost).
python3 llm_budget_guard.py guard --cap 5.00 --model gpt-4o-mini \
  --input-tokens 12000 --output-tokens 3000 --label "nightly-agent"
```

Exit 0 = within cap (and recorded, unless `--check-only`). Exit 2 = the
cap would be exceeded, no cap was configured, or the ledger could not be
read/written — in every case **stop the run and tell the user**; never
retry around a blocked guard or silently raise the cap. Blocked spend is
not recorded. Ledger defaults to `~/.llm-budget-guard/spend.db`
(`--db` / `LLM_BUDGET_GUARD_DB` to override; cap via `--cap` /
`LLM_BUDGET_GUARD_DAILY_CAP_USD`). Days are UTC.

### 4. `report` — where did the money go?

```bash
python3 llm_budget_guard.py report --days 7 --format markdown
python3 llm_budget_guard.py report --since 2026-12-01 --format json
```

### 5. MCP server

`python3 llm_budget_guard.py mcp` runs a stdio MCP server exposing
`estimate_cost`, `check_endpoint`, `record_usage`, and `budget_status`.
`record_usage` with a `cap_usd` fails closed exactly like `guard`.
See `mcp.json` in the repo root for a ready-made descriptor.

## Recommended agent workflow

1. `estimate` the planned run; if a free-tier model can do the job, say so
   and `check-endpoint` it before committing the user to a paid route.
2. `guard --check-only` with the user's daily cap before starting.
3. After each paid call (or batch), `guard` again to record actual spend.
4. On exit 2: stop, report spent/cap/remaining, and ask — do not proceed.
5. `report --format markdown` when the user asks what they spent.

## Rules

- Never print, log, or store API keys. Keys come from environment
  variables the user already controls (`--api-key-env NAME`).
- Never invent a price or a free-tier limit. Estimates are labelled as a
  snapshot; free tiers are rate-limited, not unlimited — say that plainly.
- A blocked guard is a hard stop, not a warning. Do not split a call,
  switch ledgers, or raise the cap to get around it without the user
  explicitly changing their budget.
- The free self-hosted CLI is the full product. A hosted Pro tier
  (team budgets, alerts, dashboards) is described in `PRICING.md`; do not
  promise it exists until the user confirms it is live.
