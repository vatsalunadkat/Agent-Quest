#!/bin/bash
# Agent Quest — double-click to launch the dashboard.
export BUN_INSTALL="$HOME/.bun"
export PATH="$HOME/.bun/bin:$PATH"
REPO="$HOME/Documents/GitHub/Agent-Quest"
URL="http://localhost:4445"

cd "$REPO" 2>/dev/null || { echo "Agent Quest not found at $REPO"; echo "Press any key to close."; read -r -n1; exit 1; }

# Already running? Just open the browser.
if curl -sf --connect-timeout 1 "$URL" >/dev/null 2>&1; then
  echo "Agent Quest is already running - opening $URL"
  open "$URL"
  exit 0
fi

echo "Starting Agent Quest...  (your browser will open at $URL in a moment)"
echo "Keep this window open. Close it or press Ctrl-C to stop."
echo
exec bun start
