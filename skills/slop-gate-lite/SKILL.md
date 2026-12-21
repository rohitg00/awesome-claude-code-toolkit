---
name: slop-gate-lite
description: Run an offline pre-merge diff check on AI-written code before committing or opening a pull request, catching hallucinated or undeclared imports, debug leftovers, truncation placeholders, and oversized diffs.
---

# Slop Gate Lite

Use this skill after writing or editing code and before committing, opening a pull request, or reporting the work as done.

## Setup

Install via skills.sh or clone the standalone Python script (Python 3.8+, standard library only, offline, read-only):

```bash
npx skills add NorthlineSystems/slop-gate-lite
```

Or clone directly:

```bash
git clone https://github.com/NorthlineSystems/slop-gate-lite.git
```

## Usage

Run against working-tree changes, staged changes, or a base branch:

```bash
python3 /path/to/slop-gate-lite/scripts/slopgate_lite.py .
python3 /path/to/slop-gate-lite/scripts/slopgate_lite.py . --staged
python3 /path/to/slop-gate-lite/scripts/slopgate_lite.py . --base main
```

## Checks

| ID | Level | What it checks |
|---|---|---|
| SG01 | FAIL | Hallucinated or undeclared imports not present in `package.json`, `requirements*.txt`, `pyproject.toml`, stdlib, or local modules |
| SG02 | FAIL / WARN | Debug leftovers: `debugger`, `breakpoint()`, `pdb` (FAIL); `console.log`, `print()` (WARN) |
| SG03 | FAIL / WARN | Truncation and placeholder slop: `// ... rest of the code unchanged` (FAIL); new `TODO`/`FIXME` or stubs (WARN) |
| SG05 | WARN / FAIL | Oversized diffs exceeding review limits (`--max-lines`, `--max-files`) |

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
