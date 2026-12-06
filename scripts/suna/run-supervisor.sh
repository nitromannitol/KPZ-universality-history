#!/usr/bin/env bash
# The supervisor (Claude Opus 5.5, effort xhigh). Start it in tmux:
#   tmux new-session -d -s lpp-supervisor "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/run-supervisor.sh"
#   run-supervisor.sh          new conversation
#   run-supervisor.sh resume   continue the most recent conversation in the repository
source "$(dirname "$0")/common.sh"
cd "$REPO" || exit 1
CL=(claude --model claude-opus-5-5 --effort xhigh --dangerously-skip-permissions)
if [ "${1:-}" = resume ]; then
  "${CL[@]}" --continue
else
  "${CL[@]}" "Read notes/2026-12-06-suna-supervisor-brief.md and follow it. Do the first round now."
fi
printf '\nclaude exited with status %s. Resume with: bash %s resume\n' "$?" "$0"
exec bash
