#!/usr/bin/env node
/**
 * Claude Code WorktreeCreate hook wrapper (cross-platform: macOS, Linux, Windows).
 *
 * Hook contract:
 *   - Reads JSON on stdin (expects at least `name`; uses `cwd` or process.cwd()).
 *   - Resolves base ref (WT_GUARD_BASE -> origin/HEAD -> main -> master -> HEAD).
 *   - Refuses to overwrite an existing `wt/<slug>` branch.
 *   - Creates the git worktree via `git worktree add -b wt/<slug> <path> <baseRef>`.
 *   - Copies gitignored regular files matching `.worktreeinclude` (names/count logged to stderr).
 *   - Runs `wt-guard check --base <baseRef>` with ALL diagnostics sent to stderr.
 *   - Writes ONLY the absolute path of the created worktree to stdout.
 *
 * Environment overrides:
 *   - WT_GUARD_BASE     Base ref to branch from (default: origin/HEAD, main, master, or HEAD).
 *   - WT_GUARD_VERSION  Pinned npm version/tag for npx (default: "0.1.3").
 *   - WT_GUARD_BIN      Path to a local CLI JS entrypoint (overrides npx).
 *   - WT_GUARD_STRICT   Set to "1" to roll back worktree + branch on collisions/warnings.
 *   - WT_GUARD_NO_TSC   Set to "1" to skip TypeScript checks during hook creation.
 */
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

const DEFAULT_WT_GUARD_VERSION = '0.1.3';
const SAFE_VERSION_RE = /^[0-9A-Za-z._-]+$/;

function readStdin() {
  return fs.readFileSync(0, 'utf8').trim();
}

function runGit(args, cwd) {
  return spawnSync('git', args, {
    cwd,
    encoding: 'utf8',
    maxBuffer: 20 * 1024 * 1024,
  });
}

function runToStderr(cmd, args, cwd, useShell = false) {
  const res = spawnSync(cmd, args, {
    cwd,
    encoding: 'utf8',
    shell: useShell,
    maxBuffer: 20 * 1024 * 1024,
  });
  if (res.stdout) process.stderr.write(res.stdout);
  if (res.stderr) process.stderr.write(res.stderr);
  return res.status ?? 1;
}

function refExists(repoRoot, ref) {
  return runGit(['rev-parse', '--verify', '--quiet', `${ref}^{commit}`], repoRoot).status === 0;
}

function resolveBaseRef(repoRoot) {
  const explicit = process.env.WT_GUARD_BASE?.trim();
  if (explicit) {
    if (!refExists(repoRoot, explicit)) {
      process.stderr.write(`worktree-create: WT_GUARD_BASE "${explicit}" is not a valid commit ref\n`);
      process.exit(2);
    }
    return explicit;
  }

  const originHead = runGit(['symbolic-ref', '--quiet', 'refs/remotes/origin/HEAD'], repoRoot);
  if (originHead.status === 0) {
    const target = originHead.stdout.trim();
    const shortName = target.replace(/^refs\/remotes\/origin\//, '');
    if (refExists(repoRoot, shortName)) return shortName;
    if (refExists(repoRoot, target)) return target;
  }

  if (runGit(['show-ref', '--verify', '--quiet', 'refs/heads/main'], repoRoot).status === 0) {
    return 'main';
  }
  if (runGit(['show-ref', '--verify', '--quiet', 'refs/heads/master'], repoRoot).status === 0) {
    return 'master';
  }
  return 'HEAD';
}

function findAttachedWorktreeForBranch(repoRoot, branchName) {
  const res = runGit(['worktree', 'list', '--porcelain'], repoRoot);
  if (res.status !== 0) return null;
  const targetRef = `refs/heads/${branchName}`;
  for (const block of res.stdout.split(/\r?\n\r?\n/)) {
    let wtPath = null;
    let branch = null;
    for (const line of block.split(/\r?\n/)) {
      if (line.startsWith('worktree ')) wtPath = line.slice('worktree '.length).trim();
      else if (line.startsWith('branch ')) branch = line.slice('branch '.length).trim();
    }
    if (branch === targetRef && wtPath) return wtPath;
  }
  return null;
}

function isSafeRelativePath(rel) {
  if (!rel) return false;
  const posix = rel.replace(/\\/g, '/');
  if (posix.startsWith('/') || /^[A-Za-z]:/.test(posix)) return false;
  const parts = posix.split('/');
  if (parts.some((p) => p === '..' || p === '')) return false;
  if (parts[0]?.toLowerCase() === '.git') return false;
  return true;
}

function copyWorktreeIncludeFiles(repoRoot, worktreePath) {
  const includeFile = path.join(repoRoot, '.worktreeinclude');
  if (!fs.existsSync(includeFile)) return [];

  let includeText = '';
  try {
    includeText = fs.readFileSync(includeFile, 'utf8');
  } catch {
    return [];
  }

  const hasPatterns = includeText
    .split(/\r?\n/)
    .some((line) => {
      const trimmed = line.trim();
      return trimmed.length > 0 && !trimmed.startsWith('#');
    });
  if (!hasPatterns) return [];

  const ignoredRes = runGit(['ls-files', '-z', '--others', '--ignored', '--exclude-standard'], repoRoot);
  const includedRes = runGit(
    ['ls-files', '-z', '--others', '--ignored', `--exclude-from=${includeFile}`],
    repoRoot,
  );
  if (ignoredRes.status !== 0 || includedRes.status !== 0) {
    process.stderr.write('worktree-create: warning: failed to evaluate .worktreeinclude via git ls-files\n');
    return [];
  }

  const ignoredSet = new Set(ignoredRes.stdout.split('\0').filter(Boolean));
  const candidates = includedRes.stdout
    .split('\0')
    .filter((rel) => rel && ignoredSet.has(rel))
    .sort((a, b) => a.localeCompare(b));

  const realRepoRoot = fs.realpathSync(repoRoot);
  const realRootPrefix = realRepoRoot.endsWith(path.sep) ? realRepoRoot : `${realRepoRoot}${path.sep}`;
  const copied = [];

  for (const rel of candidates) {
    if (!isSafeRelativePath(rel)) {
      process.stderr.write(`worktree-create: skipped unsafe .worktreeinclude path: ${rel}\n`);
      continue;
    }

    const srcPath = path.join(repoRoot, rel);
    const destPath = path.join(worktreePath, rel);

    let lstat;
    try {
      lstat = fs.lstatSync(srcPath);
    } catch {
      continue;
    }

    if (lstat.isDirectory()) continue;
    if (lstat.isSymbolicLink()) {
      try {
        const realTarget = fs.realpathSync(srcPath);
        const insideRepo =
          process.platform === 'win32'
            ? realTarget.toLowerCase().startsWith(realRootPrefix.toLowerCase())
            : realTarget.startsWith(realRootPrefix);
        if (!insideRepo || !fs.statSync(realTarget).isFile()) {
          process.stderr.write(`worktree-create: skipped symlink outside repo: ${rel}\n`);
          continue;
        }
      } catch {
        continue;
      }
    } else if (!lstat.isFile()) {
      continue;
    }

    // Never overwrite tracked or already-present files in the new worktree.
    if (fs.existsSync(destPath)) continue;

    fs.mkdirSync(path.dirname(destPath), { recursive: true });
    fs.copyFileSync(srcPath, destPath);
    copied.push(rel.replace(/\\/g, '/'));
  }

  if (copied.length > 0) {
    process.stderr.write(
      `worktree-create: copied ${copied.length} .worktreeinclude file(s) (${copied.join(', ')}); copied .env files will be checked for shared DB collisions\n`,
    );
  }
  return copied;
}

// Validate WT_GUARD_VERSION up front (before touching git state) when set or using npx.
const wtGuardVersion = process.env.WT_GUARD_VERSION !== undefined
  ? process.env.WT_GUARD_VERSION.trim()
  : DEFAULT_WT_GUARD_VERSION;
if (!process.env.WT_GUARD_BIN || process.env.WT_GUARD_VERSION !== undefined) {
  if (!wtGuardVersion || !SAFE_VERSION_RE.test(wtGuardVersion)) {
    process.stderr.write(
      `worktree-create: invalid WT_GUARD_VERSION "${process.env.WT_GUARD_VERSION ?? ''}"; expected semver or dist-tag matching /^[0-9A-Za-z._-]+$/\n`,
    );
    process.exit(2);
  }
}

const rawInput = readStdin();
let payload = {};
if (rawInput) {
  try {
    payload = JSON.parse(rawInput);
  } catch (err) {
    process.stderr.write(`worktree-create: invalid stdin JSON: ${err.message}\n`);
    process.exit(2);
  }
}

const baseCwd = path.resolve(typeof payload.cwd === 'string' && payload.cwd ? payload.cwd : process.cwd());
const rawName = typeof payload.name === 'string' && payload.name.trim() ? payload.name.trim() : `wt-${Date.now()}`;
const safeSlug = rawName.replace(/[^a-zA-Z0-9._-]+/g, '-').replace(/^-+|-+$/g, '') || `wt-${Date.now()}`;

const topLevel = runGit(['rev-parse', '--show-toplevel'], baseCwd);
if (topLevel.status !== 0) {
  process.stderr.write(`worktree-create: not a git repository: ${baseCwd}\n`);
  process.exit(2);
}

const repoRoot = path.resolve(topLevel.stdout.trim());
const baseRef = resolveBaseRef(repoRoot);
process.stderr.write(`worktree-create: branching from base ref "${baseRef}"\n`);

const worktreeBase = path.join(repoRoot, '.claude', 'worktrees');
const worktreePath = path.join(worktreeBase, safeSlug);
const branchName = `wt/${safeSlug}`;

// Refuse to overwrite an existing branch; distinguish active worktree vs. stale branch.
if (runGit(['show-ref', '--verify', '--quiet', `refs/heads/${branchName}`], repoRoot).status === 0) {
  const attachedPath = findAttachedWorktreeForBranch(repoRoot, branchName);
  if (attachedPath) {
    process.stderr.write(
      `worktree-create: branch "${branchName}" is already checked out in active worktree "${attachedPath}". Choose a different name or remove that worktree first.\n`,
    );
  } else {
    process.stderr.write(
      `worktree-create: stale branch "${branchName}" already exists (not attached to any active worktree). Clean it up with 'git branch -d ${branchName}' (or configure the WorktreeRemove hook) before reusing "${safeSlug}".\n`,
    );
  }
  process.exit(1);
}

fs.mkdirSync(worktreeBase, { recursive: true });

const addStatus = runToStderr('git', ['worktree', 'add', '-b', branchName, worktreePath, baseRef], repoRoot);
if (addStatus !== 0) {
  process.stderr.write(`worktree-create: git worktree add failed for ${worktreePath}\n`);
  process.exit(addStatus);
}

copyWorktreeIncludeFiles(repoRoot, worktreePath);

const checkArgs = ['check', '--base', baseRef];
if (process.env.WT_GUARD_NO_TSC === '1') checkArgs.push('--no-tsc');
if (process.env.WT_GUARD_STRICT === '1') checkArgs.push('--strict');

let guardStatus;
if (process.env.WT_GUARD_BIN) {
  guardStatus = runToStderr(process.execPath, [process.env.WT_GUARD_BIN, ...checkArgs], repoRoot);
} else {
  const npxCmd = process.platform === 'win32' ? 'npx.cmd' : 'npx';
  guardStatus = runToStderr(
    npxCmd,
    ['--yes', `wt-guard@${wtGuardVersion}`, ...checkArgs],
    repoRoot,
    process.platform === 'win32',
  );
}

if (guardStatus !== 0 && process.env.WT_GUARD_STRICT === '1') {
  process.stderr.write(
    `worktree-create: blocked by wt-guard (exit ${guardStatus}); rolling back ${worktreePath} and branch ${branchName}\n`,
  );
  runToStderr('git', ['worktree', 'remove', '--force', worktreePath], repoRoot);
  runToStderr('git', ['branch', '-D', branchName], repoRoot);
  process.exit(guardStatus);
}

// Claude Code WorktreeCreate contract: stdout must contain ONLY the absolute worktree path.
process.stdout.write(`${worktreePath}\n`);
