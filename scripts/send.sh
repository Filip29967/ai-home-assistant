#!/usr/bin/env bash
dir="$(dirname "$0")"
file="$1"
h="$2"

[ -z "$h" ] && { echo "Use: send.sh FILENAME"; exit 1; }
[ -e "$file" ] || { echo "Doesn't exist: $file"; exit 1; }

if ! ssh -o BatchMode=yes -o ConnectTimeout=5 "$h" true 2>/dev/null; then
  "$dir/wakeup.sh" "$h" || { echo "$h: cannot reach, didn't send"; exit 1; }
fi

ssh "$h" mkdir -p kangaroo && scp -r "$file" "$h:kangaroo/" && echo "Sent to $h directory kangaroo"
