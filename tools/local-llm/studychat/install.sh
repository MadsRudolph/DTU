#!/bin/bash
# Install Study Chat on this machine (no sudo):
#   - systemd user service `studychat` (starts at login, restarts on failure)
#   - ~/.config/studychat/config.json (machine settings: which model, how much on the GPU) if missing
#   - launcher entry "Study Chat" (opens http://127.0.0.1:8791 as an app window)
#   - ~/Documents/MATLAB/ask.m -> this repo's ask.m (MATLAB command window client)
#
#   bash install.sh                 install / update
#   bash install.sh --uninstall
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
UNIT="$HOME/.config/systemd/user/studychat.service"
APP="$HOME/.local/share/applications/study-chat.desktop"
CFG="$HOME/.config/studychat/config.json"

if [ "${1:-}" = "--uninstall" ]; then
  systemctl --user disable --now studychat.service 2>/dev/null || true
  rm -f "$UNIT" "$APP"; systemctl --user daemon-reload
  [ -L "$HOME/Documents/MATLAB/ask.m" ] && rm "$HOME/Documents/MATLAB/ask.m"
  echo "Removed (config kept in $CFG)."; exit 0
fi

mkdir -p "$(dirname "$UNIT")" "$(dirname "$APP")" "$(dirname "$CFG")" "$HOME/Documents/MATLAB"
cat > "$UNIT" <<EOF
[Unit]
Description=Study Chat (local LLM + course notes) on 127.0.0.1:8791
After=network.target

[Service]
ExecStart=/usr/bin/python3 $HERE/server.py
Environment=PATH=$HOME/.lmstudio/bin:$HOME/.local/bin:/usr/local/bin:/usr/bin
Restart=on-failure
RestartSec=5
Nice=5

[Install]
WantedBy=default.target
EOF

if [ ! -f "$CFG" ]; then
  # Defaults; edit per machine (see README: the laptop uses its own quiet settings).
  cat > "$CFG" <<'EOF'
{
  "model": "qwen-local",
  "model_key": "qwen/qwen3.5-9b",
  "gpu": "0.6",
  "context": 16384,
  "parallel": 1
}
EOF
  echo "Wrote default $CFG"
fi

LAUNCH="omarchy-launch-webapp"; command -v omarchy-launch-webapp >/dev/null || LAUNCH="xdg-open"
cat > "$APP" <<EOF
[Desktop Entry]
Name=Study Chat
Comment=Local LLM answering from the course notes (offline)
Exec=sh -c 'systemctl --user start studychat.service; sleep 1; $LAUNCH http://127.0.0.1:8791'
Terminal=false
Type=Application
Icon=accessories-dictionary
Categories=Education;
EOF

ASK="$(dirname "$(dirname "$(dirname "$HERE")")")/Obsidian/Ask"
mkdir -p "$ASK"
[ -f "$ASK/Ask.md" ] || cat > "$ASK/Ask.md" <<'EOF2'
Write a question on a new line starting with `??`, then press Enter twice. The answer appears below it in about a minute.
`??+` = with thinking (slow), `??-` = without the notes, `??62755` = another course. This folder stays on this machine (not in git).

EOF2

if [ -e "$HOME/Documents/MATLAB/ask.m" ] && [ ! -L "$HOME/Documents/MATLAB/ask.m" ]; then
  mv "$HOME/Documents/MATLAB/ask.m" "$HOME/Documents/MATLAB/ask_old_$(date +%Y%m%d%H%M).m.txt"
fi
ln -sfn "$(dirname "$HERE")/ask.m" "$HOME/Documents/MATLAB/ask.m"

systemctl --user daemon-reload
systemctl --user enable studychat.service >/dev/null
systemctl --user restart studychat.service
sleep 2
systemctl --user --no-pager --lines=3 status studychat.service | head -5
echo "Open: Study Chat in the app launcher, or http://127.0.0.1:8791. MATLAB: ask(\"...\")"
