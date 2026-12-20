#!/usr/bin/env bash
set -euo pipefail

# Claude Code WorktreeCreate hook wrapper (macOS / Linux / Windows Git Bash).
# Reads JSON on stdin, creates the git worktree, runs wt-guard with diagnostics
# redirected to stderr, and prints ONLY the absolute worktree path on stdout.

INPUT_JSON="$(cat)"

PARSED="$(INPUT_JSON="$INPUT_JSON" node -e '
const raw = process.env.INPUT_JSON || "{}";
const data = JSON.parse(raw);
const cwd = data.cwd || process.cwd();
const name = (data.name || ("wt-" + Date.now())).replace(/[^a-zA-Z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || ("wt-" + Date.now());
process.stdout.write(cwd + "\n" + name + "\n");
')"

BASE_CWD="$(printf '%s\n' "$PARSED" | sed -n '1p')"
SLUG="$(printf '%s\n' "$PARSED" | sed -n '2p')"

REPO_ROOT="$(git -C "$BASE_CWD" rev-parse --show-toplevel)"
WT_BASE="${REPO_ROOT}/.claude/worktrees"
WT_PATH="${WT_BASE}/${SLUG}"
BRANCH="wt/${SLUG}"

mkdir -p "$WT_BASE"
git -C "$REPO_ROOT" worktree add -b "$BRANCH" "$WT_PATH" HEAD 1>&2

GUARD_ARGS=(check)
if [[ "${WT_GUARD_NO_TSC:-0}" == "1" ]]; then
  GUARD_ARGS+=(--no-tsc)
fi
if [[ "${WT_GUARD_STRICT:-0}" == "1" ]]; then
  GUARD_ARGS+=(--strict)
fi

set +e
if [[ -n "${WT_GUARD_BIN:-}" ]]; then
  (cd "$REPO_ROOT" && node "$WT_GUARD_BIN" "${GUARD_ARGS[@]}") 1>&2
  GUARD_STATUS=$?
else
  (cd "$REPO_ROOT" && npx --yes wt-guard "${GUARD_ARGS[@]}") 1>&2
  GUARD_STATUS=$?
fi
set -e

if [[ "$GUARD_STATUS" -ne 0 && "${WT_GUARD_STRICT:-0}" == "1" ]]; then
  echo "worktree-create: blocked by wt-guard (exit ${GUARD_STATUS}); removing ${WT_PATH}" >&2
  git -C "$REPO_ROOT" worktree remove --force "$WT_PATH" 1>&2 || true
  git -C "$REPO_ROOT" branch -D "$BRANCH" 1>&2 || true
  exit "$GUARD_STATUS"
fi

# Print ONLY the absolute worktree path on stdout.
printf '%s\n' "$WT_PATH"
