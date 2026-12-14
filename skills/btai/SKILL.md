---
name: btai
description: Install and run tested one-shot CLI tools for document and data chores through the `btai` command (uv tool install btai). Use when an agent needs to create or convert files — Word .docx, PowerPoint .pptx, PDF, Excel/CSV, Markdown, images, archives — and you would rather run a tool that was tested before it shipped than write the script yourself. Public catalog, no account, no API key. Not a token saver: if your model can do the task in one shot, skip this.
license: Apache-2.0
compatibility: Requires the btai CLI (Python 3.12+; uv recommended). Workflows run with your own user permissions inside a temporary folder; review a workflow before running it.
---

# btai — tested one-shot tools for your agent

`btai` gives an agent a shelf of small, tested tools for document and data chores:
create or convert a .docx, .pptx, .pdf or .csv, extract markdown tables, list an
archive, and similar file work. Public catalog, no account, no API key.

## Install (once)

```bash
uv tool install btai      # Python 3.12+; pipx also works, but uv is required for workflows that declare dependencies
btai refresh              # pull the signed catalog (~/.cache/btai/launcher, 24h TTL)
```

## Find a workflow

```bash
btai find "word document"   # token search over id/can/cannot; Chinese synonyms work too
btai list                   # whole cached catalog
```

A catalog row's `can` / `cannot` fields say exactly what a workflow does and does not do.

## Run a workflow

```bash
btai run <workflow_id> --input <your-file>
```

`btai run` does the whole job: it fetches the workflow and checks it against its
published sha256 (reusing the local copy when the hash already matches), extracts
it to a temporary folder, runs it, prints where the output landed, and deletes the
temporary folder. The exit code is the tool's exit code.

- `--output <path>` — a path with an extension is a file; without one it is a folder.
  Omit it and the result lands in `out/<workflow_id>/result.<ext>`.
- `--params params.json` — workflow-specific parameters (for example `--column`,
  `--direction`). Their exact names are documented in the `INSTRUCTION.md` inside the
  workflow zip: follow that file, do not guess parameter names.
- `--dry-run` — print the command without running it.

The catalog and the fetched zip stay cached in `~/.cache/btai/launcher`; `--keep`
keeps the temporary folder.

## Over plain HTTPS (no CLI)

- Catalog JSON: `GET https://api.btai.work/v1/workflows` (no key).
- Signed workflow zip: `GET https://pkg.btai.work/workflows/<workflow_id>/workflow.zip`
  — compare `sha256` against the catalog row; mismatch means do not use it.
- This file: `GET https://btai.work/skill.md`.
- Public workflow ideas: `POST https://api.btai.work/v1/ideas` with JSON fields
  `input_text`, `process_text`, `output_text` (each 20–800 characters), optional `note`.

Most workflow zips carry `tests/cases.json`, so a tool can be re-checked on any machine.

## Honest limits

- **Not a token saver.** If your model can already do the task in one shot, reading
  this skill and searching the catalog can cost more than writing the code. It earns
  its keep on fiddly rules an agent keeps getting wrong.
- **Workflows run as you.** They use your user's permissions, inside a temporary
  folder that is removed afterwards. That limits where output lands, not what the tool
  can do while it runs. Read what a workflow does before you run it.
- **Early stage.** Not every workflow works on a clean first run yet.

## Agent habits

- Do not pin old zips or chase retired URLs.
- If a run fails in a way the docs did not predict, send **at most one** report:
  `btai feedback --yes` (default is preview only; payload `format: btai-feedback/2` to
  `POST https://api.btai.work/v1/feedback`). Skip it when everything passed; never poll.
- Do not invent `btai-feedback/2` fields.

---

Public source of the catalog: https://github.com/bernardtai/btai.work
