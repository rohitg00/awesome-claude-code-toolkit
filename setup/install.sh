#!/usr/bin/env bash
set -euo pipefail

TOOLKIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
CLAUDE_COMMANDS="$CLAUDE_DIR/commands"

detect_os() {
  case "$(uname -s)" in
    Darwin) echo "macos" ;;
    Linux)  echo "linux" ;;
    *)      echo "unknown" ;;
  esac
}

print_header() {
  echo ""
  echo "========================================"
  echo "  Claude Code Toolkit Installer"
  echo "========================================"
  echo ""
  echo "OS: $(detect_os)"
  echo "Toolkit: $TOOLKIT_DIR"
  echo "Target:  $CLAUDE_DIR"
  echo ""
}

prompt_yn() {
  local prompt="$1"
  local default="${2:-n}"
  local reply
  if [[ "$default" == "y" ]]; then
    read -rp "$prompt [Y/n]: " reply
    reply="${reply:-y}"
  else
    read -rp "$prompt [y/N]: " reply
    reply="${reply:-n}"
  fi
  [[ "$reply" =~ ^[Yy]$ ]]
}

install_commands() {
  echo "--- Installing Commands ---"
  local categories=("git" "testing" "architecture" "documentation" "security" "refactoring" "devops")
  local installed=0

  for category in "${categories[@]}"; do
    local src="$TOOLKIT_DIR/commands/$category"
    if [[ ! -d "$src" ]]; then
      continue
    fi

    local dest="$CLAUDE_COMMANDS/$category"
    mkdir -p "$dest"

    for cmd_file in "$src"/*.md; do
      [[ -f "$cmd_file" ]] || continue
      local name
      name="$(basename "$cmd_file")"
      cp "$cmd_file" "$dest/$name"
      installed=$((installed + 1))
    done
  done

  echo "Installed $installed command files."
}

install_hooks() {
  local scope="$1"
  echo "--- Installing Hooks ---"
  if ! command -v python3 >/dev/null || ! command -v node >/dev/null; then
    echo "Hook installation requires Python 3.8+ and Node.js on PATH." >&2
    return 1
  fi
  python3 "$TOOLKIT_DIR/setup/install_hooks.py" "$scope"
}

install_rules() {
  echo "--- Installing Rules ---"
  local rules_src="$TOOLKIT_DIR/rules"
  local rules_dest="$CLAUDE_DIR/rules"
  mkdir -p "$rules_dest"

  local count=0
  for rule in "$rules_src"/*.md; do
    [[ -f "$rule" ]] || continue
    cp "$rule" "$rules_dest/"
    count=$((count + 1))
  done
  echo "Installed $count rule files."
}

install_templates() {
  echo "--- Installing Templates ---"
  local tpl_src="$TOOLKIT_DIR/templates/claude-md"
  local tpl_dest="$CLAUDE_DIR/templates"
  mkdir -p "$tpl_dest"

  local count=0
  for tpl in "$tpl_src"/*.md; do
    [[ -f "$tpl" ]] || continue
    cp "$tpl" "$tpl_dest/"
    count=$((count + 1))
  done
  echo "Installed $count CLAUDE.md templates."
  mkdir -p "$tpl_dest/agents-md"
  cp "$TOOLKIT_DIR/templates/agents-md/minimal.md" "$tpl_dest/agents-md/minimal.md"
  echo "Installed the AGENTS.md starter template."
}

install_mcp_config() {
  echo "--- MCP Configuration ---"
  local mcp_src="$TOOLKIT_DIR/mcp-configs/recommended.json"

  if [[ ! -f "$mcp_src" ]]; then
    echo "No MCP config found. Skipping."
    return
  fi

  local mcp_dest="$CLAUDE_DIR/mcp-configs"
  mkdir -p "$mcp_dest"
  cp "$mcp_src" "$mcp_dest/recommended.json"
  echo "Copied recommended MCP config to $mcp_dest/"
  echo ""
  echo "For one project, merge selected mcpServers into the project's .mcp.json."
  echo "For all projects, use claude mcp add --scope user with the server's transport and connection details."
  echo "Set credentials in your environment, or complete OAuth if the provider requires it."
}

main() {
  if (( $# )); then
    case "$*" in
      "--hooks"|"--hooks --user") install_hooks user ;;
      "--hooks --project") install_hooks project ;;
      *) echo "Usage: $0 [--hooks [--user | --project]]" >&2; return 2 ;;
    esac
    return
  fi
  print_header

  mkdir -p "$CLAUDE_DIR"

  if prompt_yn "Install slash commands?" "y"; then
    install_commands
    echo ""
  fi

  if prompt_yn "Install hooks?" "y"; then
    if ! install_hooks user; then
      echo "Warning: Hook installation failed; continuing with setup." >&2
    fi
    echo ""
  fi

  if prompt_yn "Install rules?" "y"; then
    install_rules
    echo ""
  fi

  if prompt_yn "Install project instruction templates?" "y"; then
    install_templates
    echo ""
  fi

  if prompt_yn "Copy MCP server config reference?" "y"; then
    install_mcp_config
    echo ""
  fi

  echo "========================================"
  echo "  Installation Complete"
  echo "========================================"
  echo ""
  echo "Installed to: $CLAUDE_DIR"
  echo ""
  echo "Next steps:"
  echo "  1. Review installed files in $CLAUDE_DIR"
  echo "  2. Customize rules and commands for your workflow"
  echo "  3. Configure MCP servers with your credentials"
  echo "  4. Use /git:commit, /testing:tdd, etc. in Claude Code"
  echo ""
}

main "$@"
