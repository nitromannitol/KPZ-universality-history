#!/usr/bin/env bash
# The agy worker (Gemini 4 Carbon, effort high; Carbon has no xhigh). Start it in tmux:
#   tmux new-session -d -s lpp-carbon "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/run-carbon.sh <folder>"
#   run-carbon.sh <folder>          new conversation; <folder> is relative to the repository and holds PROMPT.md
#   run-carbon.sh <folder> resume   continue the most recent conversation
source "$(dirname "$0")/common.sh"
DIR="$REPO/$1"
cd "$DIR" || exit 1
mkdir -p .build
AGY=(nice -n 10 agy --model gemini-4-carbon-high --effort high --dangerously-skip-permissions --add-dir "$REPO" --log-file "$DIR/.build/agy-carbon.log")
if [ "${2:-}" = resume ]; then
  "${AGY[@]}" --continue
else
  "${AGY[@]}" -i "Read PROMPT.md in this folder and follow it. If log.md or REPORT.md already exist here, an earlier worker started this task: read them first and continue from where it stopped. Keep REPORT.md and log.md in this folder current."
fi
printf "\nagy exited with status %s. Resume with: bash %s %s resume\n" "$?" "$0" "$1"
exec bash
