---
name: shift-handover
description: Run agent work as relaying shifts so nothing is lost, overwritten, or falsely reported. Use when a session is ending or context is running low, when another agent or a fresh session will continue the work, when resuming a task from a previous shift, or when several agents may write to the same repository. Provides a task card (goal + acceptance), checkpoints that require a concrete next action, a handover capsule for the successor, a repo write lock, and a push that is verified instead of believed.
license: MIT
metadata:
  author: l2757429060-hub
  repository: https://github.com/l2757429060-hub/shift-handover
  source: https://github.com/l2757429060-hub/shift-handover/tree/main/skills/shift-handover
  copyright: Copyright (c) 2026 l2757429060-hub
---

# Shift Handover

Work does not end when a session ends. Treat long-running agent work as **shifts**: each shift opens a task card, checkpoints what it actually finished, and leaves a **handover capsule** that the next shift reads before touching anything.

Three failure modes this prevents:

| Failure | What it looks like | What it costs |
|---|---|---|
| **Amnesia** | Context is compacted, the process restarts, another agent takes over — nobody knows what the last shift did or what comes next | Redone work, or skipped verification |
| **Collision** | Two agents edit the same repo at once; the later write silently wins | Lost code, no attribution |
| **Fake success** | Network blip, expired token, protected branch — the agent still reports "pushed" | You think it is backed up; it is not |

## When to use

Use this skill when any of these is true:

- a session is ending, context is near full, or the work will continue in a fresh session
- work is handed to another agent, another model, or another machine
- you are **resuming** a task that someone (or a past you) left unfinished
- more than one agent or worker may write to the same repository at the same time
- the user wants a durable record of what was done, decided, and left open

Skip it for a one-shot question or a task finished in this session with nothing to hand over.

## Setup (once per repo)

```bash
pip install shift-handover     # Python 3.10+, zero dependencies
handover init                  # creates .handover/
```

From a source checkout without installing: `python -m handover ...`.

## The protocol

### 1. Open the task card — start of a task

```bash
handover worklog open t-auth \
  --title "fix token refresh" \
  --goal "refresh tokens before they expire" \
  --accept "pytest -q passes" \
  --accept "renewal covered by a new test"
```

`--accept` is the definition of done. A task without acceptance criteria is already a handover bug: the next shift cannot verify anything. Re-running `open` keeps the fields you do not pass.

### 2. Checkpoint after every verifiable step

```bash
handover worklog checkpoint t-auth --phase build \
  --did "wrote expiry parsing and the renewal path" \
  --next "run pytest -q" \
  --next "fix failures" \
  --file src/auth/token.py
```

A checkpoint **must** carry what was actually done (`--did`) and at least one concrete next action (`--next`). "continue" is not a next action. Blocked? Say what blocks you: `--blocker "needs staging credentials"`.

### 3. End the shift with a capsule

```bash
handover worklog capsule t-auth
```

The capsule is a compact prompt (2400 chars by default) that keeps the head — goal, acceptance, status, base commit vs HEAD, what the previous shift did — and a protected tail — next actions in order, the rules, the path to the full log. Paste it at the top of the next agent's prompt.

When you spawn workers through the scheduler (`handover run`), the capsule is written to `.handover/prompts/<task>.md` and exposed to the child process as `$handover_CAPSULE` (with `$handover_TASK` and `$handover_SLOT`).

### 4. Start of the next shift

Read the capsule first. Then:

1. run `git status` — check the tree before assuming anything is yours
2. do the next actions **in order**, checkpoint after each
3. do not redo work the capsule says was done — verify it instead
4. if baseline drifted (`base != HEAD`), diff only the files the task touched

### 5. Close the task

```bash
handover worklog checkpoint t-auth --phase done --did "..." --next "..."
```

or from the Python API: `Worklog(".handover/worklog").close("t-auth", summary="...")` — status becomes `done` and no next action remains.

## Parallel workers

When more than one process can touch the repository:

- **Serialize writes with the lock.** `handover lock --wait 30` before editing, `handover lock --release` after. A stale or unreadable lock (empty file, broken JSON) is reclaimed and moved to history, never silently deleted.
- **Queue the work.** `handover add "run tests" -- python -m pytest -q`, then `handover run --max-parallel 2 --max-per-day 40`. A claimed task carries a lease; if the worker dies, the lease expires and `reclaim_expired()` returns the task to the pool. Attempts grow on claim, so a worker-killing task cannot retry forever. `handover drain` stops claiming new work without killing what runs.
- **Verify the push.** Use `handover push` instead of a raw `git push`. It returns `ok: true` only when the remote SHA from `ls-remote` equals local HEAD; failures are classified (`AUTH` / `PROTECTED` / `REJECTED` / `NETWORK_DOWN` / `CONFIG`) and parked in `.handover/outbox/` for `handover push --retry`.
- **Check state health.** `handover doctor` (read-only, exit 1 on FAIL) prints PASS / WARN / FAIL for the state directory, worklog JSON, expired leases, stale lock, unsent push outbox, pending notification retries in `notify_outbox/` (count, oldest created time, host, last error — run `handover notify --retry --webhook URL`) and journal health — run it when something smells wrong before guessing.
- **Tell a human.** `handover notify --webhook <url> --event done,fail` pushes matching journal events from the last 24h (`--since`) to a Feishu custom bot or any JSON webhook; exit 1 means the provider rejected it (Feishu says HTTP 200 with a non-zero `code`), `--dry-run` prints the payload without sending. A retryable failure (rate limit, 429/5xx, timeout, network) is parked in `notify_outbox/` without the URL or secret; `handover notify --retry --webhook <url>` resends those (add `--secret` again for signed bots; `--retry --dry-run` lists them).

## Hard rules

1. A checkpoint without a concrete next action is rejected — "continue where we left off" is not a next action.
2. Do not claim a push succeeded unless the remote SHA matches local HEAD.
3. Run `git status` first, every shift.
4. Do not silently delete a stale lock; reclaim it through the tool so it is recorded in history.
5. The capsule is a contract, not a summary: goal, acceptance, status, what the last shift did, next actions — never the transcript.
6. Do not redo work the capsule marks as done; verify it if in doubt.

## What lives where

```
.handover/
  worklog/<task>.json   structured record (append-only timeline, up to 60 segments)
  worklog/<task>.md     human-readable record
  prompts/<task>.md     capsule written by the scheduler
  queue.db              SQLite task queue (WAL)
  journal.jsonl         machine-readable audit stream
  events.log            human-readable audit stream
  repo.lock             repository write lock
  outbox/               failed pushes awaiting retry
```

`.handover/` is runtime state. Add it to `.gitignore` unless you deliberately want capsules in history.

## References

- [capsule-template.md](https://github.com/l2757429060-hub/shift-handover/blob/main/skills/shift-handover/references/capsule-template.md) — the capsule format and a plain-Markdown fallback you can write by hand (no CLI needed)
- [cli-cheatsheet.md](https://github.com/l2757429060-hub/shift-handover/blob/main/skills/shift-handover/references/cli-cheatsheet.md) — every command, and the three common flows
- [shift-handover on GitHub](https://github.com/l2757429060-hub/shift-handover) — the project this skill comes from (MIT License, Copyright (c) 2026 l2757429060-hub)
