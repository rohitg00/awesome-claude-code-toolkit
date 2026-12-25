#!/usr/bin/env bash
set -euo pipefail

# Claude Code WorktreeRemove hook wrapper (macOS / Linux / Windows Git Bash).
# Reads JSON on stdin (NUL-delimited parsing), guards against nested descendant
# worktrees, safely removes the worktree without wiping dirty changes, prunes metadata,
# and safely deletes merged `wt/*` branches (supporting bare repos via --git-common-dir).
# Keeps stdout empty; all diagnostics go to stderr.

INPUT_JSON="$(cat)"

PARSE_STATUS=""
TARGET_PATH=""
FALLBACK_CWD=""
{
  IFS= read -r -d '' PARSE_STATUS || true
  IFS= read -r -d '' TARGET_PATH || true
  IFS= read -r -d '' FALLBACK_CWD || true
} < <(INPUT_JSON="$INPUT_JSON" node -e '
const raw = (process.env.INPUT_JSON || "").trim();
let data = {};
if (raw) {
  try {
    data = JSON.parse(raw);
  } catch (err) {
    process.stderr.write("worktree-remove: invalid stdin JSON: " + err.message + "\n");
    process.stdout.write("ERR\0" + "2\0\0");
    process.exit(0);
  }
}
const wt = (typeof data.worktree_path === "string" && data.worktree_path.trim())
  || (typeof data.worktreePath === "string" && data.worktreePath.trim())
  || (typeof data.path === "string" && data.path.trim())
  || "";
if (!wt) {
  process.stderr.write("worktree-remove: missing \"worktree_path\" in stdin JSON\n");
  process.stdout.write("ERR\0" + "2\0\0");
  process.exit(0);
}
const cwd = (typeof data.cwd === "string" && data.cwd) ? data.cwd : process.cwd();
process.stdout.write("OK\0" + wt + "\0" + cwd + "\0");
')

if [[ "$PARSE_STATUS" != "OK" ]]; then
  exit "${TARGET_PATH:-2}"
fi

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

META_STATUS=""
MAIN_ROOT=""
BRANCH=""
{
  IFS= read -r -d '' META_STATUS || true
  IFS= read -r -d '' MAIN_ROOT || true
  IFS= read -r -d '' BRANCH || true
} < <(git -C "$PROBE_CWD" worktree list --porcelain -z | TARGET_PATH="$TARGET_PATH" PROBE_CWD="$PROBE_CWD" COMMON_DIR="$COMMON_DIR" node -e '
const fs = require("node:fs");
const path = require("node:path");
function canon(p) {
  const r = path.resolve(p);
  let norm = r;
  try { norm = fs.realpathSync.native(r); }
  catch { try { norm = fs.realpathSync(r); } catch {} }
  if (process.platform === "win32") {
    const root = path.parse(norm).root;
    const trimmed = norm.length > root.length ? norm.replace(/[\\/]+$/, "") : norm;
    return trimmed.toLowerCase();
  }
  return norm.length > 1 ? (norm.replace(/\/+$/, "") || "/") : norm;
}
function isStrictDescendant(child, parent) {
  if (child === parent) return false;
  const prefix = parent.endsWith(path.sep) ? parent : parent + path.sep;
  return child.startsWith(prefix);
}
const text = fs.readFileSync(0, "utf8");
const target = canon(process.env.TARGET_PATH);
let mainRoot = "";
let branch = "";
let found = false;
const descendants = [];
for (const block of text.split("\0\0")) {
  if (!block) continue;
  let wt = "", br = "", bare = false;
  for (const line of block.split("\0")) {
    if (line.startsWith("worktree ")) wt = line.slice(9);
    else if (line.startsWith("branch ")) {
      const full = line.slice(7);
      br = full.startsWith("refs/heads/") ? full.slice(11) : full;
    } else if (line === "bare") bare = true;
  }
  if (!wt) continue;
  const c = canon(wt);
  if (isStrictDescendant(c, target)) descendants.push(wt);
  if (!mainRoot && !bare && c !== target) mainRoot = wt;
  if (c === target) { found = true; branch = br; }
}
if (!found) {
  process.stderr.write("worktree-remove: \"" + process.env.TARGET_PATH + "\" is not a registered git worktree\n");
  process.stdout.write("ERR\0" + "2\0\0");
  process.exit(0);
}
if (descendants.length > 0) {
  process.stderr.write("worktree-remove: refusing to remove \"" + process.env.TARGET_PATH + "\" because it contains registered descendant worktree(s): " + descendants.join(", ") + "\n");
  process.stdout.write("ERR\0" + "1\0\0");
  process.exit(0);
}
if (!mainRoot) {
  mainRoot = path.resolve(process.env.PROBE_CWD, process.env.COMMON_DIR);
}
process.stdout.write("OK\0" + mainRoot + "\0" + branch + "\0");
')

if [[ "$META_STATUS" != "OK" ]]; then
  exit "${MAIN_ROOT:-2}"
fi

if ! git -C "$MAIN_ROOT" worktree remove "$TARGET_PATH" 1>&2; then
  echo "worktree-remove: safe removal of \"${TARGET_PATH}\" failed (uncommitted changes may be present); leaving worktree and branch intact" >&2
  exit 1
fi

git -C "$MAIN_ROOT" worktree prune 1>&2

if [[ "$BRANCH" == wt/* ]]; then
  if git -C "$MAIN_ROOT" branch -d "$BRANCH" 1>&2; then
    echo "worktree-remove: deleted merged branch \"${BRANCH}\"" >&2
  else
    echo "worktree-remove: kept unmerged branch \"${BRANCH}\"; delete manually with '\''git branch -D ${BRANCH}'\'' if no longer needed" >&2
  fi
elif [[ -n "$BRANCH" ]]; then
  echo "worktree-remove: leaving non-hook branch \"${BRANCH}\" untouched" >&2
fi
