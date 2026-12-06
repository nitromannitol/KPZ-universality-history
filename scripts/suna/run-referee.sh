#!/usr/bin/env bash
# A referee in a fresh context (Claude Opus 5.5, effort xhigh). Start it in tmux:
#   tmux new-session -d -s lpp-referee-<name> "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/run-referee.sh <brief>"
# <brief> is relative to the repository. The referee writes only the report its brief names, in checks/.
source "$(dirname "$0")/common.sh"
cd "$REPO" || exit 1
nice -n 10 claude --model claude-opus-5-5 --effort xhigh --dangerously-skip-permissions "Read $1 and follow it."
printf '\nclaude exited with status %s.\n' "$?"
exec bash
