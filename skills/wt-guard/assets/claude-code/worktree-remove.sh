#!/usr/bin/env bash
set -euo pipefail

# Claude Code WorktreeRemove hook wrapper (macOS / Linux / Windows Git Bash).
# Reads JSON on stdin (`worktree_path`, optional `cwd`), safely removes the worktree
# without wiping dirty changes, prunes metadata, and safely deletes merged `wt/*` branches.
# Keeps stdout empty; all diagnostics go to stderr.

INPUT_JSON="$(cat)"

PARSED="$(INPUT_JSON="$INPUT_JSON" node -e '
const raw = (process.env.INPUT_JSON || "").trim();
let data = {};
if (raw) {
  try {
    data = JSON.parse(raw);
  } catch (err) {
    process.stderr.write("worktree-remove: invalid stdin JSON: " + err.message + "\n");
    process.exit(2);
  }
}
const wt = (typeof data.worktree_path === "string" && data.worktree_path.trim())
  || (typeof data.worktreePath === "string" && data.worktreePath.trim())
  || (typeof data.path === "string" && data.path.trim())
  || "";
if (!wt) {
  process.stderr.write("worktree-remove: missing \"worktree_path\" in stdin JSON\n");
  process.exit(2);
}
const cwd = (typeof data.cwd === "string" && data.cwd) ? data.cwd : process.cwd();
process.stdout.write(wt + "\n" + cwd + "\n");
')"

TARGET_PATH="$(printf '%s\n' "$PARSED" | sed -n '1p')"
FALLBACK_CWD="$(printf '%s\n' "$PARSED" | sed -n '2p')"

if command -v cygpath >/dev/null 2>&1; then
  TARGET_PATH="$(cygpath -m "$TARGET_PATH")"
  FALLBACK_CWD="$(cygpath -m "$FALLBACK_CWD")"
fi

if [[ -d "$TARGET_PATH" ]]; then
  PROBE_CWD="$TARGET_PATH"
else
  PROBE_CWD="$FALLBACK_CWD"
fi

if ! COMMON_DIR="$(git -C "$PROBE_CWD" rev-parse --git-common-dir 2>/dev/null)"; then
  echo "worktree-remove: not inside a git repository: ${PROBE_CWD}" >&2
  exit 2
fi

META="$(git -C "$PROBE_CWD" worktree list --porcelain | TARGET_PATH="$TARGET_PATH" PROBE_CWD="$PROBE_CWD" COMMON_DIR="$COMMON_DIR" node -e '
const fs = require("node:fs");
const path = require("node:path");
function canon(p) {
  const r = path.resolve(p);
  try {
    const real = fs.realpathSync(r);
    return process.platform === "win32" ? real.toLowerCase() : real;
  } catch {
    return process.platform === "win32" ? r.toLowerCase() : r;
  }
}
const text = fs.readFileSync(0, "utf8");
const target = canon(process.env.TARGET_PATH);
let mainRoot = "";
let branch = "";
let found = false;
for (const block of text.split(/\r?\n\r?\n/)) {
  let wt = "", br = "", bare = false;
  for (const line of block.split(/\r?\n/)) {
    if (line.startsWith("worktree ")) wt = line.slice(9).trim();
    else if (line.startsWith("branch ")) {
      const full = line.slice(7).trim();
      br = full.startsWith("refs/heads/") ? full.slice(11) : full;
    } else if (line === "bare") bare = true;
  }
  if (!wt) continue;
  const c = canon(wt);
  if (!mainRoot && !bare && c !== target) mainRoot = wt;
  if (c === target) { found = true; branch = br; }
}
if (!found) {
  process.stderr.write("worktree-remove: \"" + process.env.TARGET_PATH + "\" is not a registered git worktree\n");
  process.exit(2);
}
if (!mainRoot) {
  mainRoot = path.dirname(path.resolve(process.env.PROBE_CWD, process.env.COMMON_DIR));
}
process.stdout.write(mainRoot + "\n" + branch + "\n");
')"

MAIN_ROOT="$(printf '%s\n' "$META" | sed -n '1p')"
BRANCH="$(printf '%s\n' "$META" | sed -n '2p')"

if ! git -C "$MAIN_ROOT" worktree remove "$TARGET_PATH" 1>&2; then
  echo "worktree-remove: safe removal of \"${TARGET_PATH}\" failed (uncommitted changes may be present); leaving worktree and branch intact" >&2
  exit 1
fi

git -C "$MAIN_ROOT" worktree prune 1>&2

if [[ "$BRANCH" == wt/* ]]; then
  if git -C "$MAIN_ROOT" branch -d "$BRANCH" 1>&2; then
    echo "worktree-remove: deleted merged branch \"${BRANCH}\"" >&2
  else
    echo "worktree-remove: kept unmerged branch \"${BRANCH}\"; delete manually with 'git branch -D ${BRANCH}' if no longer needed" >&2
  fi
elif [[ -n "$BRANCH" ]]; then
  echo "worktree-remove: leaving non-hook branch \"${BRANCH}\" untouched" >&2
fi
