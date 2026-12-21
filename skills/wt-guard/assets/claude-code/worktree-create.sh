#!/usr/bin/env bash
set -euo pipefail

# Claude Code WorktreeCreate hook wrapper (macOS / Linux / Windows Git Bash).
# Reads JSON on stdin (NUL-delimited parsing), resolves a clean base ref preferring
# origin/<default>, checks for stale wt/<slug> branches, creates the git worktree
# (rolling back any orphan branch if worktree add fails), safely copies .worktreeinclude
# gitignored files (skipping dangling symlinks/FIFOs; rolling back on failure), runs
# wt-guard with diagnostics redirected to stderr, verifies worktree registration, and
# prints ONLY the absolute worktree path on stdout.

WT_GUARD_VERSION="${WT_GUARD_VERSION:-0.1.5}"
if [[ ! "$WT_GUARD_VERSION" =~ ^[0-9A-Za-z._-]+$ ]]; then
  echo "worktree-create: invalid WT_GUARD_VERSION \"${WT_GUARD_VERSION}\"; expected semver or dist-tag matching ^[0-9A-Za-z._-]+$" >&2
  exit 2
fi

INPUT_JSON="$(cat)"

PARSE_STATUS=""
BASE_CWD=""
SLUG=""
{
  IFS= read -r -d '' PARSE_STATUS || true
  IFS= read -r -d '' BASE_CWD || true
  IFS= read -r -d '' SLUG || true
} < <(INPUT_JSON="$INPUT_JSON" node -e '
const raw = (process.env.INPUT_JSON || "").trim();
let data = {};
if (raw) {
  try {
    data = JSON.parse(raw);
  } catch (err) {
    process.stderr.write("worktree-create: invalid stdin JSON: " + err.message + "\n");
    process.stdout.write("ERR\0" + "2\0\0");
    process.exit(0);
  }
}
const cwd = (typeof data.cwd === "string" && data.cwd) ? data.cwd : process.cwd();
const rawName = (typeof data.name === "string" && data.name.trim()) ? data.name.trim() : ("wt-" + Date.now());
const name = rawName.replace(/[^a-zA-Z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || ("wt-" + Date.now());
process.stdout.write("OK\0" + cwd + "\0" + name + "\0");
')

if [[ "$PARSE_STATUS" != "OK" ]]; then
  exit "${BASE_CWD:-2}"
fi

REPO_ROOT="$(git -C "$BASE_CWD" rev-parse --show-toplevel)"
WT_BASE="${REPO_ROOT}/.claude/worktrees"
WT_PATH="${WT_BASE}/${SLUG}"
BRANCH="wt/${SLUG}"

# Resolve base ref: WT_GUARD_BASE -> origin/<default> (only if valid commit) -> main -> master -> HEAD.
BASE_REF=""
if [[ -n "${WT_GUARD_BASE:-}" ]]; then
  if ! git -C "$REPO_ROOT" rev-parse --verify --quiet "${WT_GUARD_BASE}^{commit}" >/dev/null 2>&1; then
    echo "worktree-create: WT_GUARD_BASE \"${WT_GUARD_BASE}\" is not a valid commit ref" >&2
    exit 2
  fi
  BASE_REF="$WT_GUARD_BASE"
fi

if [[ -z "$BASE_REF" ]]; then
  if ORIGIN_TARGET="$(git -C "$REPO_ROOT" symbolic-ref --quiet refs/remotes/origin/HEAD 2>/dev/null)"; then
    REMOTE_REF="${ORIGIN_TARGET#refs/remotes/}"
    if git -C "$REPO_ROOT" rev-parse --verify --quiet "${REMOTE_REF}^{commit}" >/dev/null 2>&1; then
      BASE_REF="$REMOTE_REF"
    elif git -C "$REPO_ROOT" rev-parse --verify --quiet "${ORIGIN_TARGET}^{commit}" >/dev/null 2>&1; then
      BASE_REF="$ORIGIN_TARGET"
    fi
  fi
fi

if [[ -z "$BASE_REF" ]]; then
  if git -C "$REPO_ROOT" show-ref --verify --quiet refs/heads/main; then
    BASE_REF="main"
  elif git -C "$REPO_ROOT" show-ref --verify --quiet refs/heads/master; then
    BASE_REF="master"
  else
    BASE_REF="HEAD"
  fi
fi

# Determine whether a Windows batch wrapper could be invoked and guard baseRef/WT_GUARD_BIN before touching git.
IS_WIN_BASH=0
case "$(uname -s 2>/dev/null || true)" in
  MINGW*|MSYS*|CYGWIN*) IS_WIN_BASH=1 ;;
esac

NPX_CLI_JS=""
if [[ -z "${WT_GUARD_BIN:-}" && "$IS_WIN_BASH" -eq 1 ]]; then
  NPX_CLI_JS="$(node -e '
    const fs = require("node:fs");
    const path = require("node:path");
    const p = path.join(path.dirname(process.execPath), "node_modules", "npm", "bin", "npx-cli.js");
    if (fs.existsSync(p)) process.stdout.write(p);
  ')"
fi

USES_WIN_BATCH=0
if [[ "$IS_WIN_BASH" -eq 1 ]]; then
  if [[ -n "${WT_GUARD_BIN:-}" && "${WT_GUARD_BIN,,}" =~ \.(cmd|bat)$ ]]; then
    USES_WIN_BATCH=1
    if ! WT_GUARD_BIN="$WT_GUARD_BIN" node -e '
      if (/["\r\n%!&|<>^]/.test(process.env.WT_GUARD_BIN || "")) process.exit(1);
    '; then
      echo "worktree-create: invalid WT_GUARD_BIN \"${WT_GUARD_BIN}\": contains unsafe cmd.exe characters" >&2
      exit 2
    fi
  elif [[ -z "${WT_GUARD_BIN:-}" && -z "$NPX_CLI_JS" ]]; then
    USES_WIN_BATCH=1
  fi
fi

if [[ "$USES_WIN_BATCH" -eq 1 ]]; then
  if ! BASE_REF="$BASE_REF" node -e '
    if (/[&|<>^%"\x27()!;`\r\n\0]/.test(process.env.BASE_REF || "")) process.exit(1);
  '; then
    echo "worktree-create: refusing base ref \"${BASE_REF}\" containing shell metacharacters when invoking a Windows batch wrapper" >&2
    exit 2
  fi
fi

echo "worktree-create: branching from base ref \"${BASE_REF}\"" >&2

find_attached_worktree() {
  git -C "$REPO_ROOT" worktree list --porcelain -z | BRANCH="$BRANCH" node -e '
    const fs = require("node:fs");
    const text = fs.readFileSync(0, "utf8");
    const target = "refs/heads/" + process.env.BRANCH;
    for (const block of text.split("\0\0")) {
      if (!block) continue;
      let wt = "", br = "";
      for (const line of block.split("\0")) {
        if (line.startsWith("worktree ")) wt = line.slice(9);
        else if (line.startsWith("branch ")) br = line.slice(7);
      }
      if (br === target && wt) { process.stdout.write(wt); break; }
    }
  '
}

# Refuse to overwrite an existing branch; distinguish active worktree vs. stale branch.
if git -C "$REPO_ROOT" show-ref --verify --quiet "refs/heads/${BRANCH}"; then
  ATTACHED_PATH="$(find_attached_worktree)"
  if [[ -n "$ATTACHED_PATH" ]]; then
    echo "worktree-create: branch \"${BRANCH}\" is already checked out in active worktree \"${ATTACHED_PATH}\". Choose a different name or remove that worktree first." >&2
  else
    echo "worktree-create: stale branch \"${BRANCH}\" already exists (not attached to any active worktree). Clean it up with '\''git branch -d ${BRANCH}'\'' (or configure the WorktreeRemove hook) before reusing \"${SLUG}\"." >&2
  fi
  exit 1
fi

rollback_created() {
  git -C "$REPO_ROOT" worktree remove --force "$WT_PATH" 1>&2 || true
  git -C "$REPO_ROOT" worktree prune 1>&2 || true
  git -C "$REPO_ROOT" branch -D "$BRANCH" 1>&2 || true
}

mkdir -p "$WT_BASE"
set +e
git -C "$REPO_ROOT" worktree add -b "$BRANCH" "$WT_PATH" "$BASE_REF" 1>&2
ADD_STATUS=$?
set -e

if [[ "$ADD_STATUS" -ne 0 ]]; then
  echo "worktree-create: git worktree add failed for ${WT_PATH}" >&2
  if git -C "$REPO_ROOT" show-ref --verify --quiet "refs/heads/${BRANCH}"; then
    ATTACHED_AFTER="$(find_attached_worktree)"
    if [[ -z "$ATTACHED_AFTER" ]]; then
      git -C "$REPO_ROOT" worktree prune 1>&2 || true
      git -C "$REPO_ROOT" branch -D "$BRANCH" 1>&2 || true
    fi
  fi
  exit "$ADD_STATUS"
fi

# Safely copy gitignored regular files matching .worktreeinclude; roll back on failure.
set +e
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
if (ig.status !== 0 || inc.status !== 0) {
  process.stderr.write("worktree-create: failed to evaluate .worktreeinclude via git ls-files\n");
  process.exit(1);
}
const igSet = new Set(ig.stdout.split("\0").filter(Boolean));
const cands = inc.stdout.split("\0").filter((r) => r && igSet.has(r)).sort((a, b) => a.localeCompare(b));
const realRoot = fs.realpathSync.native(repoRoot);
const realPrefix = realRoot.endsWith(path.sep) ? realRoot : realRoot + path.sep;
const noFollow = typeof fs.constants.O_NOFOLLOW === "number" ? fs.constants.O_NOFOLLOW : 0;
const nonBlock = typeof fs.constants.O_NONBLOCK === "number" ? fs.constants.O_NONBLOCK : 0;
const wtStat = fs.lstatSync(wtPath);
if (wtStat.isSymbolicLink() || !wtStat.isDirectory()) {
  process.stderr.write("worktree-create: worktree root is not a real directory\n");
  process.exit(1);
}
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
  const isSym = lst.isSymbolicLink();
  if (!isSym && !lst.isFile()) continue;
  let realSrc = src;
  if (isSym) {
    try {
      realSrc = fs.realpathSync.native(src);
    } catch (e) {
      if (e && e.code === "ENOENT") {
        process.stderr.write("worktree-create: skipped dangling source symlink: " + posix + "\n");
        continue;
      }
      throw e;
    }
    const ok = process.platform === "win32"
      ? realSrc.toLowerCase().startsWith(realPrefix.toLowerCase())
      : realSrc.startsWith(realPrefix);
    if (!ok) {
      process.stderr.write("worktree-create: skipped symlink outside repo: " + rel + "\n");
      continue;
    }
  }
  let cur = wtPath;
  for (let i = 0; i < parts.length - 1; i++) {
    cur = path.join(cur, parts[i]);
    let segStat;
    try { segStat = fs.lstatSync(cur); }
    catch (e) {
      if (e && e.code === "ENOENT") { fs.mkdirSync(cur); continue; }
      throw e;
    }
    if (segStat.isSymbolicLink() || !segStat.isDirectory()) {
      process.stderr.write("worktree-create: refusing to traverse symlink or non-directory parent in destination: " + parts.slice(0, i + 1).join("/") + "\n");
      process.exit(1);
    }
  }
  try {
    const dStat = fs.lstatSync(dst);
    if (dStat.isSymbolicLink()) {
      process.stderr.write("worktree-create: refusing to copy onto destination symlink: " + posix + "\n");
      process.exit(1);
    }
    continue;
  } catch (e) {
    if (!e || e.code !== "ENOENT") throw e;
  }
  let srcFd;
  try {
    srcFd = fs.openSync(realSrc, fs.constants.O_RDONLY | nonBlock | (isSym ? 0 : noFollow));
  } catch (e) {
    if (e && e.code === "ENOENT") {
      process.stderr.write("worktree-create: skipped missing source entry: " + posix + "\n");
      continue;
    }
    throw e;
  }
  let buf;
  let mode = 0o600;
  try {
    const sStat = fs.fstatSync(srcFd);
    if (!sStat.isFile()) {
      process.stderr.write("worktree-create: skipped non-regular source file: " + posix + "\n");
      continue;
    }
    mode = sStat.mode & 0o777;
    buf = fs.readFileSync(srcFd);
  } finally {
    fs.closeSync(srcFd);
  }
  let dstFd;
  try {
    dstFd = fs.openSync(dst, fs.constants.O_WRONLY | fs.constants.O_CREAT | fs.constants.O_EXCL | noFollow, mode);
  } catch (e) {
    if (e && e.code === "EEXIST") {
      if (fs.lstatSync(dst).isSymbolicLink()) {
        process.stderr.write("worktree-create: refusing to copy onto destination symlink: " + posix + "\n");
        process.exit(1);
      }
      continue;
    }
    throw e;
  }
  try {
    fs.writeFileSync(dstFd, buf);
  } catch (e) {
    try { fs.closeSync(dstFd); } catch {}
    try { fs.unlinkSync(dst); } catch {}
    throw e;
  }
  fs.closeSync(dstFd);
  copied.push(posix);
}
if (copied.length > 0) {
  process.stderr.write("worktree-create: copied " + copied.length + " .worktreeinclude file(s) (" + copied.join(", ") + "); copied .env files will be checked for shared DB collisions across non-base worktrees\n");
}
'
COPY_STATUS=$?
set -e

if [[ "$COPY_STATUS" -ne 0 ]]; then
  echo "worktree-create: .worktreeinclude copy failed; rolling back ${WT_PATH} and branch ${BRANCH}" >&2
  rollback_created
  exit "$COPY_STATUS"
fi

GUARD_ARGS=(check --base "$BASE_REF")
if [[ "${WT_GUARD_NO_TSC:-0}" == "1" ]]; then
  GUARD_ARGS+=(--no-tsc)
fi
if [[ "${WT_GUARD_STRICT:-0}" == "1" ]]; then
  GUARD_ARGS+=(--strict)
fi

set +e
if [[ -n "${WT_GUARD_BIN:-}" ]]; then
  if [[ "$IS_WIN_BASH" -eq 1 && "${WT_GUARD_BIN,,}" =~ \.(cmd|bat)$ ]]; then
    (cd "$REPO_ROOT" && "$WT_GUARD_BIN" "${GUARD_ARGS[@]}") 1>&2
  else
    (cd "$REPO_ROOT" && node "$WT_GUARD_BIN" "${GUARD_ARGS[@]}") 1>&2
  fi
  GUARD_STATUS=$?
elif [[ -n "$NPX_CLI_JS" ]]; then
  (cd "$REPO_ROOT" && node "$NPX_CLI_JS" --yes "wt-guard@${WT_GUARD_VERSION}" "${GUARD_ARGS[@]}") 1>&2
  GUARD_STATUS=$?
else
  (cd "$REPO_ROOT" && npx --yes "wt-guard@${WT_GUARD_VERSION}" "${GUARD_ARGS[@]}") 1>&2
  GUARD_STATUS=$?
fi
set -e

if [[ "$GUARD_STATUS" -ne 0 && "${WT_GUARD_STRICT:-0}" == "1" ]]; then
  echo "worktree-create: blocked by wt-guard (exit ${GUARD_STATUS}); rolling back ${WT_PATH} and branch ${BRANCH}" >&2
  rollback_created
  exit "$GUARD_STATUS"
fi

# Pre-publish ownership check: verify WT_PATH is still registered on wt/<slug>.
if ! git -C "$REPO_ROOT" worktree list --porcelain -z | WT_PATH="$WT_PATH" BRANCH="$BRANCH" node -e '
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
  const text = fs.readFileSync(0, "utf8");
  const wantPath = canon(process.env.WT_PATH);
  const wantRef = "refs/heads/" + process.env.BRANCH;
  let matched = false;
  for (const block of text.split("\0\0")) {
    if (!block) continue;
    let wt = "", br = "";
    for (const line of block.split("\0")) {
      if (line.startsWith("worktree ")) wt = line.slice(9);
      else if (line.startsWith("branch ")) br = line.slice(7);
    }
    if (wt && canon(wt) === wantPath && br === wantRef) { matched = true; break; }
  }
  if (!matched) process.exit(1);
'; then
  echo "worktree-create: worktree \"${WT_PATH}\" is no longer registered on branch \"${BRANCH}\"" >&2
  exit 1
fi

# Print ONLY the absolute worktree path on stdout.
printf '%s\n' "$WT_PATH"
