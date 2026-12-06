#!/usr/bin/env bash
# Backstop: every 45 minutes, commit and push whatever changed in the agent folders, so that agent
# work reaches GitHub even if the supervisor stalls. Files over 5 MB are left out and logged.
# Start it in tmux:
#   tmux new-session -d -s lpp-autopush "bash ~/Dropbox/Curr_Projects/LPP/scripts/suna/autopush.sh"
source "$(dirname "$0")/common.sh"
cd "$REPO" || exit 1
AGENT_DIRS=(work/numerics-busemann-brownian/neon-open-questions work/numerics-busemann-brownian/codex-universality)
PATTERN='^work/numerics-busemann-brownian/(neon-open-questions|codex-universality)/'
LOG="$HOME/.local/share/lpp-autopush.log"
while true; do
  sleep "${INTERVAL:-2700}"
  {
    if [ -e .git/index.lock ]; then echo "$(date) index locked, skipped"; continue; fi
    [ -z "$(git status --porcelain -- "${AGENT_DIRS[@]}")" ] && continue
    if git diff --cached --name-only | grep -q -v -E "$PATTERN"; then echo "$(date) other changes staged, skipped"; continue; fi
    git add -- "${AGENT_DIRS[@]}"
    git diff --cached --name-only | while IFS= read -r f; do
      if [ -f "$f" ] && [ "$(stat -c%s "$f")" -gt 5242880 ]; then git restore --staged -- "$f"; echo "$(date) left out $f, over 5 MB"; fi
    done
    git diff --cached --quiet && continue
    if git commit -q -m "Snapshot of agent work in progress (unrefereed)" -m "Automatic commit by scripts/suna/autopush.sh of the agent folders only." -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" && git push -q origin main; then
      echo "$(date) pushed $(git rev-parse --short HEAD)"
    else
      echo "$(date) commit or push failed"
    fi
  } >> "$LOG" 2>&1
done
