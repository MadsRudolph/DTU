#!/usr/bin/env bash
# Mirror the desktop's commits to the laptop during exam-prep days.
# Git carries the text, Syncthing already carries the binaries.
# Usage: tools/dtu-mirror.sh [interval_seconds]   (loops; Ctrl+C to stop)
set -u
LAPTOP=${LAPTOP:-mads@omarchy}
INTERVAL=${1:-600}
REPO=$HOME/DTU
QUIZ="5. Semester/Electroacoustics/Labs/Project/Final design/quiz/"
LOG=$HOME/.local/state/dtu-mirror.log
mkdir -p "$(dirname "$LOG")"

log() { echo "$(date '+%F %T') $*" | tee -a "$LOG"; }

# On the laptop, drop untracked files that Syncthing delivered and git now tracks
# with identical bytes; anything that differs is moved to a backup folder.
LAPTOP_PULL='cd ~/DTU && git fetch -q && B=~/dtu-pull-backup-$(date +%F); \
git ls-files --others --exclude-standard -z | while IFS= read -r -d "" f; do \
  git cat-file -e "origin/main:$f" 2>/dev/null || continue; \
  if [ "$(git hash-object "$f")" = "$(git rev-parse "origin/main:$f")" ]; then rm "$f"; \
  else mkdir -p "$B/$(dirname "$f")"; mv "$f" "$B/$f"; fi; done; \
git merge -q --ff-only origin/main && git log -1 --format=%h'

while :; do
  cd "$REPO" || exit 1
  git fetch -q origin
  if [ -n "$(git rev-list HEAD..origin/main)" ]; then
    if ! git -c rebase.autoStash=true pull -q --rebase; then
      git rebase --abort 2>/dev/null
      log "desktop: pull --rebase failed, left as it was; fix by hand"
    fi
  fi
  if [ -n "$(git rev-list origin/main..HEAD)" ]; then
    git push -q origin HEAD:main && log "desktop: pushed $(git log -1 --format=%h)" \
      || log "desktop: push failed"
  fi
  if out=$(ssh -o ConnectTimeout=8 -o BatchMode=yes "$LAPTOP" "$LAPTOP_PULL" 2>&1); then
    log "laptop: at $out"
  else
    log "laptop: unreachable or pull failed: $(echo "$out" | tail -1)"
  fi
  if [ -d "$REPO/$QUIZ" ]; then
    rsync -a -e "ssh -o BatchMode=yes" "$REPO/$QUIZ" "$LAPTOP:DTU/$QUIZ" 2>/dev/null \
      || log "laptop: quiz rsync failed"
  fi
  sleep "$INTERVAL"
done
