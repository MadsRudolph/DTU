#!/usr/bin/env bash
# Wait for a fresh Herdr server, then save this PC as machine "desktop" on the laptop.
OLD=$1
for i in $(seq 1 720); do
  NEW=$(pgrep -xf '/usr/bin/herdr server' | head -1)
  if [ -n "$NEW" ] && [ "$NEW" != "$OLD" ]; then
    sleep 10
    ssh -o BatchMode=yes mads@omarchy 'herdr machine add mads@desktop --label desktop --remote-session default' \
      >> ~/.local/state/herdr-after-restart.log 2>&1
    echo "exit $? at $(date +%T)" >> ~/.local/state/herdr-after-restart.log
    exit 0
  fi
  sleep 5
done
