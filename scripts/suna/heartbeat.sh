#!/usr/bin/env bash
# Every 30 minutes, ask the supervisor for one round. Start it in tmux:
#   tmux new-session -d -s lpp-heartbeat "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/heartbeat.sh"
source "$(dirname "$0")/common.sh"
while true; do
  sleep "${INTERVAL:-1800}"
  if tmux has-session -t lpp-supervisor 2>/dev/null; then
    tmux send-keys -t lpp-supervisor -l "Round of $(date '+%Y-%m-%d %H:%M'): do one round as in notes/2026-12-06-suna-supervisor-brief.md, section Each round."
    sleep 1
    tmux send-keys -t lpp-supervisor Enter
  fi
done
