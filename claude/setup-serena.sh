#!/usr/bin/env bash
set -euo pipefail

uv tool install -p 3.13 serena-agent
serena init
sed -i '' 's/^web_dashboard_open_on_launch:$/web_dashboard_open_on_launch: false/' "$HOME/.serena/serena_config.yml"
claude mcp remove serena -s user >/dev/null 2>&1 || true
claude mcp add --scope user serena -- "$HOME/.local/bin/serena" start-mcp-server --context claude-code --project-from-cwd
