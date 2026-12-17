#!/bin/bash
# Double-click to open the Noise dashboard on http://localhost:8308
# Close this window to stop it.
cd "$(dirname "$0")" || exit 1
PORT=8308
while lsof -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; do PORT=$((PORT+1)); done
echo "Noise dashboard: http://localhost:$PORT   (close this window to stop)"
( sleep 1; open "http://localhost:$PORT/index.html" ) &
exec python3 -m http.server "$PORT" --bind 127.0.0.1
