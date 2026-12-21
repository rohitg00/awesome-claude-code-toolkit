---
name: slop-gate-lite
description: Run an offline pre-merge diff check on AI-written code before committing or opening a pull request, catching hallucinated or undeclared imports, debug leftovers, truncation placeholders, and oversized diffs.
---

# Slop Gate Lite

Use this skill after writing or editing code and before committing, opening a pull request, or reporting the work as done.

## Setup

The scanner is a single Python script (Python 3.8+, standard library only, offline, read-only). Get it one of two ways:

1. Install the upstream skill. Since commit `2f44c87` the scanner is bundled inside the skill folder, so the installed skill is self-contained:

```bash
npx skills add NorthlineSystems/slop-gate-lite
```

   The scanner is then at `<skill-dir>/scripts/slopgate_lite.py`, where `<skill-dir>` is the installed skill directory (for example `.claude/skills/slop-gate-lite`).

2. Or clone the repository; the scanner is at `slop-gate-lite/scripts/slopgate_lite.py`:

```bash
git clone https://github.com/NorthlineSystems/slop-gate-lite.git
```

## Usage

Run from the root of the project you want to check (the `.` argument is the project root). Replace `<scanner>` with the path from Setup:

```bash
python3 <scanner> .
python3 <scanner> . --staged
python3 <scanner> . --base main
```

## Checks

| ID | Level | What it checks |
|---|---|---|
| SG01 | FAIL | Hallucinated or undeclared imports not present in `package.json`, `requirements*.txt`, `pyproject.toml`, stdlib, or local modules |
| SG02 | FAIL / WARN | Debug leftovers: `debugger`, `breakpoint()`, `pdb` (FAIL); `console.log`, `print()` (WARN) |
| SG03 | FAIL / WARN | Truncation and placeholder slop: `// ... rest of the code unchanged` (FAIL); new `TODO`/`FIXME` or stubs (WARN) |
| SG05 | WARN / FAIL | Oversized diffs exceeding review limits (`--max-lines`, `--max-files`) |

SG01 scope: imports are checked only in Python files and JS/TS-family files. Python imports are verified against `requirements*.txt`/`pyproject.toml` and JS/TS imports against `package.json`; if Python files change without a Python manifest, or JS/TS files change without a `package.json`, SG01 reports an INFO note that those imports were not verified instead of a FAIL. Imports in Go, Ruby, Java, Rust and other languages are not checked, so review those manually.

## Exit Codes

- `0`: No FAIL findings in completed Lite checks.
- `1`: At least one FAIL finding; fix every FAIL and re-run before committing.
- `2`: Usage error.
- `3`: Nothing to check (no changed lines).

## Guidelines

- Verify undeclared package names on npm or PyPI before installing them.
- Replace truncation comments with complete implementations; never drop existing code.
- Review test diffs manually alongside this check, as Lite does not check test assertions or scope creep.
- Source: [NorthlineSystems/slop-gate-lite](https://github.com/NorthlineSystems/slop-gate-lite) (Northline Systems Free Sampler License v1.0).
