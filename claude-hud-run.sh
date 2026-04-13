#!/usr/bin/env bash
plugin_dir=$(ls -d "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"/plugins/cache/claude-hud/claude-hud/*/ 2>/dev/null \
  | awk -F/ '{ print $(NF-1) "\t" $0 }' \
  | sort -t. -k1,1n -k2,2n -k3,3n -k4,4n \
  | tail -1 | cut -f2-)

# Pass terminal width so the plugin can render bars correctly
cols=$(tput cols 2>/dev/null)
if [[ -n "$cols" ]]; then
  export COLUMNS="$cols"
fi

# Auto-detect node path (works on macOS with homebrew and Linux)
node_path=$(which node 2>/dev/null || echo "/usr/local/bin/node")
exec "$node_path" "${plugin_dir}dist/index.js"
