#!/usr/bin/env bash
# The agy worker (Gemini 4 Neon, effort xhigh). Start it in tmux:
#   tmux new-session -d -s lpp-neon "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/run-neon.sh <folder>"
#   run-neon.sh <folder>          new conversation; <folder> is relative to the repository and holds PROMPT.md
#   run-neon.sh <folder> resume   continue the most recent conversation
source "$(dirname "$0")/common.sh"
DIR="$REPO/$1"
cd "$DIR" || exit 1
mkdir -p .build
AGY=(nice -n 10 agy --model gemini-4-neon-xhigh --effort xhigh --dangerously-skip-permissions --add-dir "$REPO" --log-file "$DIR/.build/agy.log")
if [ "${2:-}" = resume ]; then
  "${AGY[@]}" --continue
else
  "${AGY[@]}" -i "Read PROMPT.md in this folder and follow it. Write REPORT.md and log.md in this folder early and keep both current."
fi
printf '\nagy exited with status %s. Resume with: bash %s %s resume\n' "$?" "$0" "$1"
exec bash
