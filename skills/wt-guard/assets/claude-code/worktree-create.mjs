#!/usr/bin/env node
/**
 * Claude Code WorktreeCreate hook wrapper (cross-platform: macOS, Linux, Windows).
 *
 * Hook contract:
 *   - Reads JSON on stdin (expects at least `name`; uses `cwd` or process.cwd()).
 *   - Resolves base ref (WT_GUARD_BASE -> origin/<default> -> main -> master -> HEAD).
 *   - Refuses to overwrite an existing `wt/<slug>` branch.
 *   - Creates the git worktree via `git worktree add -b wt/<slug> <path> <baseRef>`
 *     (cleaning up any orphan branch ref if `git worktree add` fails).
 *   - Safely copies gitignored regular files matching `.worktreeinclude` using non-blocking
 *     source opens, exclusive destination opens, and symlink/parent-dir checks (rolling back
 *     the new worktree + branch on failure; skipping dangling source symlinks and FIFOs).
 *   - Runs `wt-guard check --base <baseRef>` with ALL diagnostics sent to stderr.
 *   - Verifies worktree ownership right before writing ONLY the absolute path to stdout.
 *
 * Environment overrides:
 *   - WT_GUARD_BASE     Base ref to branch from (default: origin/<default>, main, master, or HEAD).
 *   - WT_GUARD_VERSION  Pinned npm version/tag for npx (default: "0.1.5").
 *   - WT_GUARD_BIN      Path to a local CLI JS entrypoint (overrides npx).
 *   - WT_GUARD_STRICT   Set to "1" to roll back worktree + branch on collisions/warnings.
 *   - WT_GUARD_NO_TSC   Set to "1" to skip TypeScript checks during hook creation.
 */
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

const DEFAULT_WT_GUARD_VERSION = '0.1.5';
const SAFE_VERSION_RE = /^[0-9A-Za-z._-]+$/;
const SHELL_META_RE = /[&|<>^%"'()!;`\r\n\0]/;
const UNSAFE_WIN_BATCH_PATH_RE = /["\r\n%!&|<>^]/;

function readStdin() {
  return fs.readFileSync(0, 'utf8').trim();
}

function canonicalPath(p) {
  const resolved = path.resolve(p);
  let normalized = resolved;
  try {
    normalized = fs.realpathSync.native(resolved);
  } catch {
    try {
      normalized = fs.realpathSync(resolved);
    } catch {
      // Keep resolved path when target does not exist.
    }
  }
  if (process.platform === 'win32') {
    const root = path.parse(normalized).root;
    const trimmed =
      normalized.length > root.length ? normalized.replace(/[\\/]+$/, '') : normalized;
    return trimmed.toLowerCase();
  }
  return normalized.length > 1 ? normalized.replace(/\/+$/, '') || '/' : normalized;
}

function runGit(args, cwd) {
  const res = spawnSync('git', args, {
    cwd,
    encoding: 'utf8',
    maxBuffer: 20 * 1024 * 1024,
  });
  if (res.error) {
    process.stderr.write(`worktree-create: failed to execute git: ${res.error.message}\n`);
  }
  return res;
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
  if (res.error) {
    process.stderr.write(`worktree-create: failed to execute "${cmd}": ${res.error.message}\n`);
    return 1;
  }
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
    const remoteRef = target.startsWith('refs/remotes/')
      ? target.slice('refs/remotes/'.length)
      : target;
    // Prefer verified remote target (e.g. origin/main) over a potentially behind local branch.
    if (refExists(repoRoot, remoteRef)) return remoteRef;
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

function listRegisteredWorktrees(repoRoot) {
  const res = runGit(['worktree', 'list', '--porcelain', '-z'], repoRoot);
  if (res.status !== 0) return [];
  const entries = [];
  for (const block of res.stdout.split('\0\0')) {
    if (!block) continue;
    let wtPath = null;
    let branchRef = null;
    for (const line of block.split('\0')) {
      if (line.startsWith('worktree ')) wtPath = line.slice('worktree '.length);
      else if (line.startsWith('branch ')) branchRef = line.slice('branch '.length);
    }
    if (wtPath) entries.push({ wtPath, branchRef });
  }
  return entries;
}

function findAttachedWorktreeForBranch(repoRoot, branchName) {
  const targetRef = `refs/heads/${branchName}`;
  for (const entry of listRegisteredWorktrees(repoRoot)) {
    if (entry.branchRef === targetRef) return entry.wtPath;
  }
  return null;
}

function isWorktreeRegisteredOnBranch(repoRoot, worktreePath, branchName) {
  const canonTarget = canonicalPath(worktreePath);
  const targetRef = `refs/heads/${branchName}`;
  for (const entry of listRegisteredWorktrees(repoRoot)) {
    if (canonicalPath(entry.wtPath) === canonTarget && entry.branchRef === targetRef) {
      return true;
    }
  }
  return false;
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

function ensureSafeDestinationParents(worktreePath, relPosix) {
  const wtStat = fs.lstatSync(worktreePath);
  if (wtStat.isSymbolicLink() || !wtStat.isDirectory()) {
    throw new Error(`worktree root is not a real directory: ${worktreePath}`);
  }

  const parts = relPosix.split('/');
  let current = worktreePath;
  for (let i = 0; i < parts.length - 1; i++) {
    current = path.join(current, parts[i]);
    let segStat;
    try {
      segStat = fs.lstatSync(current);
    } catch (err) {
      if (err && err.code === 'ENOENT') {
        fs.mkdirSync(current);
        continue;
      }
      throw err;
    }
    if (segStat.isSymbolicLink() || !segStat.isDirectory()) {
      throw new Error(
        `refusing to traverse symlink or non-directory parent in destination: ${parts.slice(0, i + 1).join('/')}`,
      );
    }
  }
}

function copyFileExclusive(srcPath, destPath, relPosix, realRootPrefix, isSourceSymlink) {
  const noFollow = typeof fs.constants.O_NOFOLLOW === 'number' ? fs.constants.O_NOFOLLOW : 0;
  const nonBlock = typeof fs.constants.O_NONBLOCK === 'number' ? fs.constants.O_NONBLOCK : 0;

  let realSrc = srcPath;
  if (isSourceSymlink) {
    try {
      realSrc = fs.realpathSync.native(srcPath);
    } catch (err) {
      if (err && err.code === 'ENOENT') {
        process.stderr.write(`worktree-create: skipped dangling source symlink: ${relPosix}\n`);
        return false;
      }
      throw err;
    }
    const insideRepo =
      process.platform === 'win32'
        ? realSrc.toLowerCase().startsWith(realRootPrefix.toLowerCase())
        : realSrc.startsWith(realRootPrefix);
    if (!insideRepo) {
      process.stderr.write(`worktree-create: skipped symlink outside repo: ${relPosix}\n`);
      return false;
    }
  }

  // Check destination before opening: reject symlinks, skip pre-existing regular files.
  try {
    const destStat = fs.lstatSync(destPath);
    if (destStat.isSymbolicLink()) {
      throw new Error(`refusing to copy onto destination symlink: ${relPosix}`);
    }
    return false;
  } catch (err) {
    if (!err || err.code !== 'ENOENT') {
      throw err;
    }
  }

  // Use O_NONBLOCK so an ignored symlink to a FIFO without a writer cannot hang openSync.
  const srcFlags = fs.constants.O_RDONLY | nonBlock | (isSourceSymlink ? 0 : noFollow);
  let srcFd;
  try {
    srcFd = fs.openSync(realSrc, srcFlags);
  } catch (err) {
    if (err && err.code === 'ENOENT') {
      process.stderr.write(`worktree-create: skipped missing source entry: ${relPosix}\n`);
      return false;
    }
    throw err;
  }

  let srcBuf;
  let srcMode = 0o600;
  try {
    const srcStat = fs.fstatSync(srcFd);
    if (!srcStat.isFile()) {
      process.stderr.write(`worktree-create: skipped non-regular source file: ${relPosix}\n`);
      return false;
    }
    srcMode = srcStat.mode & 0o777;
    srcBuf = fs.readFileSync(srcFd);
  } finally {
    fs.closeSync(srcFd);
  }

  const destFlags = fs.constants.O_WRONLY | fs.constants.O_CREAT | fs.constants.O_EXCL | noFollow;
  let destFd;
  try {
    destFd = fs.openSync(destPath, destFlags, srcMode);
  } catch (err) {
    if (err && err.code === 'EEXIST') {
      const raced = fs.lstatSync(destPath);
      if (raced.isSymbolicLink()) {
        throw new Error(`refusing to copy onto destination symlink: ${relPosix}`);
      }
      return false;
    }
    throw err;
  }

  try {
    fs.writeFileSync(destFd, srcBuf);
  } catch (err) {
    try {
      fs.closeSync(destFd);
    } catch {
      // ignore close error on write failure
    }
    try {
      fs.unlinkSync(destPath);
    } catch {
      // ignore unlink error
    }
    throw err;
  }
  fs.closeSync(destFd);
  return true;
}

function copyWorktreeIncludeFiles(repoRoot, worktreePath) {
  const includeFile = path.join(repoRoot, '.worktreeinclude');
  if (!fs.existsSync(includeFile)) return [];

  const includeText = fs.readFileSync(includeFile, 'utf8');
  const hasPatterns = includeText.split(/\r?\n/).some((line) => {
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
    throw new Error('failed to evaluate .worktreeinclude via git ls-files');
  }

  const ignoredSet = new Set(ignoredRes.stdout.split('\0').filter(Boolean));
  const candidates = includedRes.stdout
    .split('\0')
    .filter((rel) => rel && ignoredSet.has(rel))
    .sort((a, b) => a.localeCompare(b));

  const realRepoRoot = fs.realpathSync.native(repoRoot);
  const realRootPrefix = realRepoRoot.endsWith(path.sep) ? realRepoRoot : `${realRepoRoot}${path.sep}`;
  const copied = [];

  for (const rel of candidates) {
    if (!isSafeRelativePath(rel)) {
      process.stderr.write(`worktree-create: skipped unsafe .worktreeinclude path: ${rel}\n`);
      continue;
    }

    const relPosix = rel.replace(/\\/g, '/');
    const srcPath = path.join(repoRoot, rel);
    const destPath = path.join(worktreePath, rel);

    let lstat;
    try {
      lstat = fs.lstatSync(srcPath);
    } catch {
      continue;
    }

    if (lstat.isDirectory()) continue;
    const isSym = lstat.isSymbolicLink();
    if (!isSym && !lstat.isFile()) continue;

    ensureSafeDestinationParents(worktreePath, relPosix);
    const didCopy = copyFileExclusive(srcPath, destPath, relPosix, realRootPrefix, isSym);
    if (didCopy) {
      copied.push(relPosix);
    }
  }

  if (copied.length > 0) {
    process.stderr.write(
      `worktree-create: copied ${copied.length} .worktreeinclude file(s) (${copied.join(', ')}); copied .env files will be checked for shared DB collisions across non-base worktrees\n`,
    );
  }
  return copied;
}

function resolveGuardInvocation(wtGuardVersion, checkArgs) {
  const customBin = process.env.WT_GUARD_BIN?.trim();
  if (customBin) {
    const isWinBatch = process.platform === 'win32' && /\.(cmd|bat)$/i.test(customBin);
    if (isWinBatch) {
      if (UNSAFE_WIN_BATCH_PATH_RE.test(customBin)) {
        process.stderr.write(
          `worktree-create: invalid WT_GUARD_BIN "${customBin}": contains unsafe cmd.exe characters\n`,
        );
        process.exit(2);
      }
      const quotedArgs = checkArgs.map((arg) => (/\s/.test(arg) ? `"${arg}"` : arg));
      return { cmd: `"${customBin}"`, args: quotedArgs, useShell: true };
    }
    return { cmd: process.execPath, args: [customBin, ...checkArgs], useShell: false };
  }

  if (process.platform === 'win32') {
    // Prefer running npm's npx-cli.js directly via node (shell: false) to avoid cmd.exe parsing.
    const nodeDir = path.dirname(process.execPath);
    const npxCli = path.join(nodeDir, 'node_modules', 'npm', 'bin', 'npx-cli.js');
    if (fs.existsSync(npxCli)) {
      return {
        cmd: process.execPath,
        args: [npxCli, '--yes', `wt-guard@${wtGuardVersion}`, ...checkArgs],
        useShell: false,
      };
    }
    return {
      cmd: 'npx.cmd',
      args: ['--yes', `wt-guard@${wtGuardVersion}`, ...checkArgs],
      useShell: true,
    };
  }

  return {
    cmd: 'npx',
    args: ['--yes', `wt-guard@${wtGuardVersion}`, ...checkArgs],
    useShell: false,
  };
}

function rollbackCreatedWorktree(repoRoot, worktreePath, branchName) {
  runToStderr('git', ['worktree', 'remove', '--force', worktreePath], repoRoot);
  runToStderr('git', ['worktree', 'prune'], repoRoot);
  runToStderr('git', ['branch', '-D', branchName], repoRoot);
}

// Validate WT_GUARD_VERSION up front (before touching git state).
const wtGuardVersion =
  process.env.WT_GUARD_VERSION !== undefined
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
  if (!topLevel.error) {
    process.stderr.write(`worktree-create: not a git repository: ${baseCwd}\n`);
  }
  process.exit(2);
}

const repoRoot = path.resolve(topLevel.stdout.trim());
const baseRef = resolveBaseRef(repoRoot);

const checkArgs = ['check', '--base', baseRef];
if (process.env.WT_GUARD_NO_TSC === '1') checkArgs.push('--no-tsc');
if (process.env.WT_GUARD_STRICT === '1') checkArgs.push('--strict');

const guardExec = resolveGuardInvocation(wtGuardVersion, checkArgs);
if (guardExec.useShell && SHELL_META_RE.test(baseRef)) {
  process.stderr.write(
    `worktree-create: refusing base ref "${baseRef}" containing shell metacharacters when invoking a Windows batch wrapper\n`,
  );
  process.exit(2);
}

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
  // Clean up any orphan branch created by the failed `git worktree add -b` attempt.
  if (
    runGit(['show-ref', '--verify', '--quiet', `refs/heads/${branchName}`], repoRoot).status === 0 &&
    !findAttachedWorktreeForBranch(repoRoot, branchName)
  ) {
    runToStderr('git', ['worktree', 'prune'], repoRoot);
    runToStderr('git', ['branch', '-D', branchName], repoRoot);
  }
  process.exit(addStatus);
}

try {
  copyWorktreeIncludeFiles(repoRoot, worktreePath);
} catch (err) {
  const reason = err instanceof Error ? err.message : String(err);
  process.stderr.write(
    `worktree-create: .worktreeinclude copy failed (${reason}); rolling back ${worktreePath} and branch ${branchName}\n`,
  );
  rollbackCreatedWorktree(repoRoot, worktreePath, branchName);
  process.exit(1);
}

const guardStatus = runToStderr(guardExec.cmd, guardExec.args, repoRoot, guardExec.useShell);

if (guardStatus !== 0 && process.env.WT_GUARD_STRICT === '1') {
  process.stderr.write(
    `worktree-create: blocked by wt-guard (exit ${guardStatus}); rolling back ${worktreePath} and branch ${branchName}\n`,
  );
  rollbackCreatedWorktree(repoRoot, worktreePath, branchName);
  process.exit(guardStatus);
}

// Pre-publish ownership check: verify worktreePath is still registered on wt/<slug>.
if (!isWorktreeRegisteredOnBranch(repoRoot, worktreePath, branchName)) {
  process.stderr.write(
    `worktree-create: worktree "${worktreePath}" is no longer registered on branch "${branchName}"\n`,
  );
  process.exit(1);
}

// Claude Code WorktreeCreate contract: stdout must contain ONLY the absolute worktree path.
process.stdout.write(`${worktreePath}\n`);
