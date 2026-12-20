# Claude Code Toolkit

This repository is a Claude Code plugin marketplace and a community catalog. The marketplace registry is `.claude-plugin/marketplace.json`; a README listing does not by itself register a plugin.

## Where things live

- `plugins/` contains plugin packages. A package's `.claude-plugin/plugin.json` owns its version.
- `agents/`, `skills/`, and `commands/` contain reusable Claude Code components. The [README](README.md) shows where to install each type.
- `hooks/`, `mcp-configs/`, and `templates/` hold opt-in configuration and project examples. `setup/install.sh` is the interactive installer.

## Making changes

- Follow [CONTRIBUTING.md](CONTRIBUTING.md). Keep catalog and toolkit changes separate, retain attribution, and keep README counts and links accurate.
- Validate JSON after changing manifests or presets. When Claude Code is available, run `claude plugin validate .claude-plugin/marketplace.json` and `claude plugin validate .claude-plugin/plugin.json`.
- Run `bash -n setup/install.sh` after installer changes. Test writes against a disposable home or project, not your live settings.
- Use environment variable references for credentials. Do not commit local settings or secrets.
