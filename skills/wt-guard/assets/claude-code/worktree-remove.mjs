#!/usr/bin/env node
/**
 * Claude Code WorktreeRemove hook wrapper (cross-platform: macOS, Linux, Windows).
 *
 * Hook contract:
 *   - Reads JSON on stdin (`worktree_path`, optional `cwd`).
 *   - Validates `worktree_path` belongs to a git repository and does not contain
 *     any nested registered descendant worktrees.
 *   - Removes the worktree safely (refuses to wipe uncommitted changes), prunes metadata,
 *     and safely deletes the `wt/<slug>` branch with `git branch -d` if merged.
 *   - Supports bare repositories via `--git-common-dir`.
 *   - Keeps stdout empty; all diagnostics go to stderr.
 */
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

function readStdin() {
  return fs.readFileSync(0, 'utf8').trim();
}

function runGit(args, cwd) {
  const res = spawnSync('git', args, {
    cwd,
    encoding: 'utf8',
    maxBuffer: 20 * 1024 * 1024,
  });
  if (res.error) {
    process.stderr.write(`worktree-remove: failed to execute git: ${res.error.message}\n`);
  }
  return res;
}

function runGitToStderr(args, cwd) {
  const res = runGit(args, cwd);
  if (res.stdout) process.stderr.write(res.stdout);
  if (res.stderr) process.stderr.write(res.stderr);
  if (res.error) return 1;
  return res.status ?? 1;
}

function canonicalPath(p) {
  const resolved = path.resolve(p);
  let normalized = resolved;
  try {
    // realpathSync.native expands Windows 8.3 short names (e.g. RUNNER~1) in addition to symlinks.
    normalized = fs.realpathSync.native(resolved);
  } catch {
    try {
      normalized = fs.realpathSync(resolved);
    } catch {
      // Keep resolved path when target is already absent.
    }
  }
  if (process.platform === 'win32') {
    const root = path.parse(normalized).root;
    const trimmed =
      normalized.length > root.length ? normalized.replace(/[\\/]+$/, '') : normalized;
    return trimmed.toLowerCase();
  }
  // On POSIX, backslash is a literal filename character; only trim trailing '/'.
  return normalized.length > 1 ? normalized.replace(/\/+$/, '') || '/' : normalized;
}

function isStrictDescendant(childCanon, parentCanon) {
  if (childCanon === parentCanon) return false;
  const prefix = parentCanon.endsWith(path.sep) ? parentCanon : `${parentCanon}${path.sep}`;
  return childCanon.startsWith(prefix);
}

const rawInput = readStdin();
let payload = {};
if (rawInput) {
  try {
    payload = JSON.parse(rawInput);
  } catch (err) {
    process.stderr.write(`worktree-remove: invalid stdin JSON: ${err.message}\n`);
    process.exit(2);
  }
}

const rawWorktreePath =
  (typeof payload.worktree_path === 'string' && payload.worktree_path.trim()) ||
  (typeof payload.worktreePath === 'string' && payload.worktreePath.trim()) ||
  (typeof payload.path === 'string' && payload.path.trim()) ||
  '';

if (!rawWorktreePath) {
  process.stderr.write('worktree-remove: missing "worktree_path" in stdin JSON\n');
  process.exit(2);
}

const targetPath = path.resolve(rawWorktreePath);
const probeCwd = fs.existsSync(targetPath)
  ? targetPath
  : path.resolve(typeof payload.cwd === 'string' && payload.cwd ? payload.cwd : process.cwd());

const commonDirRes = runGit(['rev-parse', '--git-common-dir'], probeCwd);
if (commonDirRes.status !== 0) {
  if (!commonDirRes.error) {
    process.stderr.write(`worktree-remove: not inside a git repository: ${probeCwd}\n`);
  }
  process.exit(2);
}

// Run worktree removal from outside targetPath so Windows does not lock the directory.
const wtListRes = runGit(['worktree', 'list', '--porcelain', '-z'], probeCwd);
if (wtListRes.status !== 0) {
  if (!wtListRes.error) {
    process.stderr.write('worktree-remove: failed to list git worktrees\n');
  }
  process.exit(2);
}

const canonTarget = canonicalPath(targetPath);
let mainRepoRoot = null;
let matchedBranch = null;
let matchedRegistered = false;
const nestedDescendants = [];

for (const block of wtListRes.stdout.split('\0\0')) {
  if (!block) continue;
  let wtPath = null;
  let branch = null;
  let bare = false;
  for (const line of block.split('\0')) {
    if (line.startsWith('worktree ')) wtPath = line.slice('worktree '.length);
    else if (line.startsWith('branch ')) {
      const full = line.slice('branch '.length);
      branch = full.startsWith('refs/heads/') ? full.slice('refs/heads/'.length) : full;
    } else if (line === 'bare') {
      bare = true;
    }
  }
  if (!wtPath) continue;
  const canonWt = canonicalPath(wtPath);
  if (isStrictDescendant(canonWt, canonTarget)) {
    nestedDescendants.push(wtPath);
  }
  if (!mainRepoRoot && !bare && canonWt !== canonTarget) {
    mainRepoRoot = path.resolve(wtPath);
  }
  if (canonWt === canonTarget) {
    matchedRegistered = true;
    matchedBranch = branch;
  }
}

if (!matchedRegistered) {
  process.stderr.write(`worktree-remove: "${targetPath}" is not a registered git worktree\n`);
  process.exit(2);
}

if (nestedDescendants.length > 0) {
  process.stderr.write(
    `worktree-remove: refusing to remove "${targetPath}" because it contains registered descendant worktree(s): ${nestedDescendants.join(', ')}\n`,
  );
  process.exit(1);
}

if (!mainRepoRoot) {
  // In a bare repo with a single worktree, commonAbs itself is the bare git directory.
  mainRepoRoot = path.resolve(probeCwd, commonDirRes.stdout.trim());
}

if (!matchedBranch && fs.existsSync(targetPath)) {
  const sym = runGit(['symbolic-ref', '--quiet', '--short', 'HEAD'], targetPath);
  if (sym.status === 0 && sym.stdout.trim()) {
    matchedBranch = sym.stdout.trim();
  }
}

const removeStatus = runGitToStderr(['worktree', 'remove', targetPath], mainRepoRoot);
if (removeStatus !== 0) {
  process.stderr.write(
    `worktree-remove: safe removal of "${targetPath}" failed (uncommitted changes may be present); leaving worktree and branch intact\n`,
  );
  process.exit(removeStatus);
}

runGitToStderr(['worktree', 'prune'], mainRepoRoot);

if (matchedBranch && matchedBranch.startsWith('wt/')) {
  const delRes = runGit(['branch', '-d', matchedBranch], mainRepoRoot);
  if (delRes.stdout) process.stderr.write(delRes.stdout);
  if (delRes.stderr) process.stderr.write(delRes.stderr);
  if (delRes.status !== 0) {
    process.stderr.write(
      `worktree-remove: kept unmerged branch "${matchedBranch}"; delete manually with 'git branch -D ${matchedBranch}' if no longer needed\n`,
    );
  } else {
    process.stderr.write(`worktree-remove: deleted merged branch "${matchedBranch}"\n`);
  }
} else if (matchedBranch) {
  process.stderr.write(`worktree-remove: leaving non-hook branch "${matchedBranch}" untouched\n`);
}
