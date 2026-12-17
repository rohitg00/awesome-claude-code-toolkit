---
name: mocktrap
description: "Stop Claude Code from faking green tests. Diff-scoped Rust Tree-sitter AST gate (<75 ms, 0/200 OSS false positives) + opt-in sandboxed --mutate check across Python, TypeScript/JS, Go, and Rust."
author: realUdachnik
version: 0.2.0
tags: [testing, hooks, rust, static-analysis, mutation-testing, quality-gate]
repository: https://github.com/realUdachnik/mocktrap
license: MIT OR Apache-2.0
---

# mocktrap

Local single-binary (7.9 MB) Rust Stop-Hook and CI gate that prevents AI coding agents from making failing test suites pass by cheating (`@pytest.mark.skip`, `#[ignore]`, self-mocking the module under test, tautological assertions, or `NODE_ENV === 'test'` production branches).

## Quick Setup

```bash
curl -fsSL https://raw.githubusercontent.com/realUdachnik/mocktrap/main/install.sh | sh
mocktrap init --agent claude
```

## Usage

- Run fast diff-scoped AST verification (<75 ms): `mocktrap check`
- Run sandboxed mutation check against newly written tests: `mocktrap check --mutate`
- Run in GitHub Actions CI: `mocktrap check --ci --base origin/main --format sarif`

## Measured Results (v0.2.0)

- Fake-green shipped rate: `50.0%` -> `16.7%` (`3.0x` reduction on 102 live agent A/B runs)
- Real bug true-fix rate (hidden oracle): `50.0%` -> `83.3%` (`+33.3 pp`)
- Red-Team adversarial evasions caught: `54 / 54` (`100%`) in hook mode
- False-positive blocks on 200 merged OSS PRs (FastAPI, Vitest, Express, Gin, Ripgrep): `0 / 200` (`0.00%`)
