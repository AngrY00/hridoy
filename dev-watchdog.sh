#!/usr/bin/env bash
# Respawn loop for the Next.js dev server.
# Keeps the dev server alive for the live preview; restarts it if it exits.
cd /home/z/my-project
while true; do
  ./node_modules/.bin/next dev -H 0.0.0.0 -p 3000 >> dev.log 2>&1
  echo "[watchdog] dev server exited ($?), respawning in 3s..." >> dev.log 2>&1
  sleep 3
done
