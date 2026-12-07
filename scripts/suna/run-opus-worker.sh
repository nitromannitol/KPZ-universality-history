#!/usr/bin/env bash
# A second worker (Claude Opus 5.5, effort xhigh), allowed by notes/2026-12-07-supervisor-addendum-primary-goal.md. Start it in tmux:
#   tmux new-session -d -s lpp-opus "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/run-opus-worker.sh <folder>"
#   run-opus-worker.sh <folder>          new conversation; <folder> is relative to the repository and holds PROMPT.md
#   run-opus-worker.sh <folder> resume   continue the most recent conversation started in <folder>
# It runs inside <folder>, so that --continue picks up its own conversation and not the supervisor's or a referee's.
source "$(dirname "$0")/common.sh"
DIR="$REPO/$1"
cd "$DIR" || exit 1
mkdir -p .build
CL=(nice -n 10 claude --add-dir "$REPO" --model claude-opus-5-5 --effort xhigh --dangerously-skip-permissions)
if [ "${2:-}" = resume ]; then
  "${CL[@]}" --continue
else
  "${CL[@]}" "Read PROMPT.md in this folder and follow it. If log.md or REPORT.md already exist here, an earlier worker started this task: read them first and continue from where it stopped. Keep REPORT.md and log.md in this folder current."
fi
printf "\nclaude exited with status %s. Resume with: bash %s %s resume\n" "$?" "$0" "$1"
exec bash
