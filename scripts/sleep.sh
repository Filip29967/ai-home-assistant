#!/usr/bin/env bash
h="$1"
[ -z "$h" ] && { echo "Device name needed"; exit 1; }

system="$(ssh -o BatchMode=yes -o ConnectTimeout=5 "$h" uname)" || { echo "$h: no connection"; exit 1; }

if [ "$system" = "Darwin" ]; then
  ssh "$h" pmset sleepnow
else
  ssh "$h" sudo -n systemctl suspend
fi
