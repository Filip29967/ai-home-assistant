#!/usr/bin/env bash
h="$1"
[ -z "$h" ] && { echo "Device name needed"; exit 1; }

system="$(ssh -o BatchMode=yes -o ConnectTimeout=5 "$h" uname)" || { echo "$h: brak połączenia"; exit 1; }

 ssh "$h" sudo -n systemctl poweroff

