#!/usr/bin/env bash
# Starts the helper now and each time you log in. Remove it with: bash install.sh remove
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
unit="$HOME/.config/systemd/user/ielts-helper.service"

if [ "${1:-}" = remove ]; then
  systemctl --user disable --now ielts-helper 2>/dev/null || true
  rm -f "$unit" "$HOME/.config/ielts-helper/code"
  systemctl --user daemon-reload
  echo "Helper removed."
  exit
fi

claude="$(command -v claude || true)"
if [ -z "$claude" ] && [ -x "$HOME/.local/bin/claude" ]; then claude="$HOME/.local/bin/claude"; fi
if [ -z "$claude" ]; then
  echo "Claude Code is not installed here. Install it, run 'claude' once to sign in, then run this again."
  exit 1
fi

mkdir -p "$(dirname "$unit")"
cat > "$unit" <<UNIT
[Unit]
Description=IELTS practice helper for Claude

[Service]
ExecStart=/usr/bin/env python3 "$here/helper.py"
Environment="CLAUDE_BIN=$claude"
Environment="PATH=$PATH"
Restart=on-failure
RestartSec=5

[Install]
WantedBy=default.target
UNIT
systemctl --user daemon-reload
systemctl --user enable ielts-helper >/dev/null 2>&1
systemctl --user restart ielts-helper
sleep 1
if ! systemctl --user is-active --quiet ielts-helper; then
  echo "The helper did not start. See why with: journalctl --user -u ielts-helper -n 20"
  exit 1
fi
echo "The helper is running."
echo "Code for the site: $(python3 "$here/helper.py" code)"
