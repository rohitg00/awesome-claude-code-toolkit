#!/usr/bin/env bash
set -euo pipefail

# Claude Code WorktreeCreate hook wrapper (macOS / Linux / Windows Git Bash).
# Reads JSON on stdin, resolves a clean base ref, checks for stale wt/<slug> branches,
# creates the git worktree, copies .worktreeinclude gitignored files, runs wt-guard
# with diagnostics redirected to stderr, and prints ONLY the absolute worktree path on stdout.

WT_GUARD_VERSION="${WT_GUARD_VERSION:-0.1.3}"
if [[ ! "$WT_GUARD_VERSION" =~ ^[0-9A-Za-z._-]+$ ]]; then
  echo "worktree-create: invalid WT_GUARD_VERSION \"${WT_GUARD_VERSION}\"; expected semver or dist-tag matching ^[0-9A-Za-z._-]+$" >&2
  exit 2
fi

INPUT_JSON="$(cat)"

PARSED="$(INPUT_JSON="$INPUT_JSON" node -e '
const raw = (process.env.INPUT_JSON || "").trim();
let data = {};
if (raw) {
  try {
    data = JSON.parse(raw);
  } catch (err) {
    process.stderr.write("worktree-create: invalid stdin JSON: " + err.message + "\n");
    process.exit(2);
  }
}
const cwd = (typeof data.cwd === "string" && data.cwd) ? data.cwd : process.cwd();
const rawName = (typeof data.name === "string" && data.name.trim()) ? data.name.trim() : ("wt-" + Date.now());
const name = rawName.replace(/[^a-zA-Z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || ("wt-" + Date.now());
process.stdout.write(cwd + "\n" + name + "\n");
')"

BASE_CWD="$(printf '%s\n' "$PARSED" | sed -n '1p')"
SLUG="$(printf '%s\n' "$PARSED" | sed -n '2p')"

REPO_ROOT="$(git -C "$BASE_CWD" rev-parse --show-toplevel)"
WT_BASE="${REPO_ROOT}/.claude/worktrees"
WT_PATH="${WT_BASE}/${SLUG}"
BRANCH="wt/${SLUG}"

# Resolve base ref: WT_GUARD_BASE -> origin/HEAD -> main -> master -> HEAD.
if [[ -n "${WT_GUARD_BASE:-}" ]]; then
  if ! git -C "$REPO_ROOT" rev-parse --verify --quiet "${WT_GUARD_BASE}^{commit}" >/dev/null 2>&1; then
    echo "worktree-create: WT_GUARD_BASE \"${WT_GUARD_BASE}\" is not a valid commit ref" >&2
    exit 2
  fi
  BASE_REF="$WT_GUARD_BASE"
elif ORIGIN_TARGET="$(git -C "$REPO_ROOT" symbolic-ref --quiet refs/remotes/origin/HEAD 2>/dev/null)"; then
  SHORT_ORIGIN="${ORIGIN_TARGET#refs/remotes/origin/}"
  if git -C "$REPO_ROOT" rev-parse --verify --quiet "${SHORT_ORIGIN}^{commit}" >/dev/null 2>&1; then
    BASE_REF="$SHORT_ORIGIN"
  elif git -C "$REPO_ROOT" rev-parse --verify --quiet "${ORIGIN_TARGET}^{commit}" >/dev/null 2>&1; then
    BASE_REF="$ORIGIN_TARGET"
  else
    BASE_REF="HEAD"
  fi
elif git -C "$REPO_ROOT" show-ref --verify --quiet refs/heads/main; then
  BASE_REF="main"
elif git -C "$REPO_ROOT" show-ref --verify --quiet refs/heads/master; then
  BASE_REF="master"
else
  BASE_REF="HEAD"
fi

echo "worktree-create: branching from base ref \"${BASE_REF}\"" >&2

# Refuse to overwrite an existing branch; distinguish active worktree vs. stale branch.
if git -C "$REPO_ROOT" show-ref --verify --quiet "refs/heads/${BRANCH}"; then
  ATTACHED_PATH="$(git -C "$REPO_ROOT" worktree list --porcelain | BRANCH="$BRANCH" node -e '
    const fs = require("node:fs");
    const text = fs.readFileSync(0, "utf8");
    const target = "refs/heads/" + process.env.BRANCH;
    for (const block of text.split(/\r?\n\r?\n/)) {
      let wt = "", br = "";
      for (const line of block.split(/\r?\n/)) {
        if (line.startsWith("worktree ")) wt = line.slice(9).trim();
        else if (line.startsWith("branch ")) br = line.slice(7).trim();
      }
      if (br === target && wt) { process.stdout.write(wt); break; }
    }
  ')"
  if [[ -n "$ATTACHED_PATH" ]]; then
    echo "worktree-create: branch \"${BRANCH}\" is already checked out in active worktree \"${ATTACHED_PATH}\". Choose a different name or remove that worktree first." >&2
  else
    echo "worktree-create: stale branch \"${BRANCH}\" already exists (not attached to any active worktree). Clean it up with '\''git branch -d ${BRANCH}'\'' (or configure the WorktreeRemove hook) before reusing \"${SLUG}\"." >&2
  fi
  exit 1
fi

mkdir -p "$WT_BASE"
git -C "$REPO_ROOT" worktree add -b "$BRANCH" "$WT_PATH" "$BASE_REF" 1>&2

# Copy gitignored regular files matching .worktreeinclude before running wt-guard check.
REPO_ROOT="$REPO_ROOT" WT_PATH="$WT_PATH" node -e '
const { spawnSync } = require("node:child_process");
const fs = require("node:fs");
const path = require("node:path");
const repoRoot = path.resolve(process.env.REPO_ROOT);
const wtPath = path.resolve(process.env.WT_PATH);
const includeFile = path.join(repoRoot, ".worktreeinclude");
if (!fs.existsSync(includeFile)) process.exit(0);
const text = fs.readFileSync(includeFile, "utf8");
const hasPatterns = text.split(/\r?\n/).some((l) => { const t = l.trim(); return t.length > 0 && !t.startsWith("#"); });
if (!hasPatterns) process.exit(0);
const ig = spawnSync("git", ["ls-files", "-z", "--others", "--ignored", "--exclude-standard"], { cwd: repoRoot, encoding: "utf8", maxBuffer: 20 * 1024 * 1024 });
const inc = spawnSync("git", ["ls-files", "-z", "--others", "--ignored", "--exclude-from=" + includeFile], { cwd: repoRoot, encoding: "utf8", maxBuffer: 20 * 1024 * 1024 });
if (ig.status !== 0 || inc.status !== 0) process.exit(0);
const igSet = new Set(ig.stdout.split("\0").filter(Boolean));
const cands = inc.stdout.split("\0").filter((r) => r && igSet.has(r)).sort((a, b) => a.localeCompare(b));
const realRoot = fs.realpathSync(repoRoot);
const realPrefix = realRoot.endsWith(path.sep) ? realRoot : realRoot + path.sep;
const copied = [];
for (const rel of cands) {
  const posix = rel.replace(/\\/g, "/");
  const parts = posix.split("/");
  if (posix.startsWith("/") || /^[A-Za-z]:/.test(posix) || parts.some((p) => p === ".." || p === "") || (parts[0] || "").toLowerCase() === ".git") {
    process.stderr.write("worktree-create: skipped unsafe .worktreeinclude path: " + rel + "\n");
    continue;
  }
  const src = path.join(repoRoot, rel);
  const dst = path.join(wtPath, rel);
  let lst;
  try { lst = fs.lstatSync(src); } catch { continue; }
  if (lst.isDirectory()) continue;
  if (lst.isSymbolicLink()) {
    try {
      const realTarget = fs.realpathSync(src);
      const ok = process.platform === "win32"
        ? realTarget.toLowerCase().startsWith(realPrefix.toLowerCase())
        : realTarget.startsWith(realPrefix);
      if (!ok || !fs.statSync(realTarget).isFile()) {
        process.stderr.write("worktree-create: skipped symlink outside repo: " + rel + "\n");
        continue;
      }
    } catch { continue; }
  } else if (!lst.isFile()) {
    continue;
  }
  if (fs.existsSync(dst)) continue;
  fs.mkdirSync(path.dirname(dst), { recursive: true });
  fs.copyFileSync(src, dst);
  copied.push(posix);
}
if (copied.length > 0) {
  process.stderr.write("worktree-create: copied " + copied.length + " .worktreeinclude file(s) (" + copied.join(", ") + "); copied .env files will be checked for shared DB collisions\n");
}
'

GUARD_ARGS=(check --base "$BASE_REF")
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
  (cd "$REPO_ROOT" && npx --yes "wt-guard@${WT_GUARD_VERSION}" "${GUARD_ARGS[@]}") 1>&2
  GUARD_STATUS=$?
fi
set -e

if [[ "$GUARD_STATUS" -ne 0 && "${WT_GUARD_STRICT:-0}" == "1" ]]; then
  echo "worktree-create: blocked by wt-guard (exit ${GUARD_STATUS}); rolling back ${WT_PATH} and branch ${BRANCH}" >&2
  git -C "$REPO_ROOT" worktree remove --force "$WT_PATH" 1>&2 || true
  git -C "$REPO_ROOT" branch -D "$BRANCH" 1>&2 || true
  exit "$GUARD_STATUS"
fi

# Print ONLY the absolute worktree path on stdout.
printf '%s\n' "$WT_PATH"
