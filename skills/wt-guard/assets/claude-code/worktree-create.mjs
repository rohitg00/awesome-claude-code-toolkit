#!/usr/bin/env node
/**
 * Claude Code WorktreeCreate hook wrapper (cross-platform: macOS, Linux, Windows).
 *
 * Hook contract:
 *   - Reads JSON on stdin (expects at least `name`; uses `cwd` or process.cwd()).
 *   - Creates the git worktree via `git worktree add`.
 *   - Runs `wt-guard check` with ALL diagnostics sent to stderr.
 *   - Writes ONLY the absolute path of the created worktree to stdout.
 *
 * Environment overrides:
 *   - WT_GUARD_BIN      Path to a local CLI JS entrypoint (default: invokes `npx --yes wt-guard`).
 *   - WT_GUARD_STRICT   Set to "1" to fail worktree creation on collisions/warnings.
 *   - WT_GUARD_NO_TSC   Set to "1" to skip TypeScript checks during hook creation.
 */
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

function readStdin() {
  return fs.readFileSync(0, 'utf8').trim();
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

const topLevel = spawnSync('git', ['rev-parse', '--show-toplevel'], {
  cwd: baseCwd,
  encoding: 'utf8',
});
if (topLevel.status !== 0) {
  process.stderr.write(`worktree-create: not a git repository: ${baseCwd}\n`);
  process.exit(2);
}

const repoRoot = path.resolve(topLevel.stdout.trim());
const worktreeBase = path.join(repoRoot, '.claude', 'worktrees');
fs.mkdirSync(worktreeBase, { recursive: true });

const worktreePath = path.join(worktreeBase, safeSlug);
const branchName = `wt/${safeSlug}`;

const addStatus = runToStderr('git', ['worktree', 'add', '-b', branchName, worktreePath, 'HEAD'], repoRoot);
if (addStatus !== 0) {
  process.stderr.write(`worktree-create: git worktree add failed for ${worktreePath}\n`);
  process.exit(addStatus);
}

const checkArgs = ['check'];
if (process.env.WT_GUARD_NO_TSC === '1') checkArgs.push('--no-tsc');
if (process.env.WT_GUARD_STRICT === '1') checkArgs.push('--strict');

let guardStatus;
if (process.env.WT_GUARD_BIN) {
  guardStatus = runToStderr(process.execPath, [process.env.WT_GUARD_BIN, ...checkArgs], repoRoot);
} else {
  const npxCmd = process.platform === 'win32' ? 'npx.cmd' : 'npx';
  guardStatus = runToStderr(
    npxCmd,
    ['--yes', 'wt-guard', ...checkArgs],
    repoRoot,
    process.platform === 'win32',
  );
}

if (guardStatus !== 0 && process.env.WT_GUARD_STRICT === '1') {
  process.stderr.write(`worktree-create: blocked by wt-guard (exit ${guardStatus}); removing ${worktreePath}\n`);
  runToStderr('git', ['worktree', 'remove', '--force', worktreePath], repoRoot);
  runToStderr('git', ['branch', '-D', branchName], repoRoot);
  process.exit(guardStatus);
}

// Claude Code WorktreeCreate contract: stdout must contain ONLY the absolute worktree path.
process.stdout.write(`${worktreePath}\n`);
