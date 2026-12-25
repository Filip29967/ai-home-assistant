#!/usr/bin/env bash

# This script is waking up device that is put as an argument and os in the file "devices_mac_adrr.env"
# After using wakeonlan command is trying to connect on ssh 10 times, if succesfully returns OK if not returns not OK
cd "$(dirname "$0")/.." || exit 1
source devices_mac_adrr.env

h="$1"
var="$(echo "$h" | tr 'a-z-' 'A-Z_')_MAC"
mac="${!var}"
[ -z "$mac" ] && { echo "Device not found: $h"; exit 1; }

wakeonlan "$mac" >/dev/null || exit 1

for i in {1..10}; do
  ssh -o BatchMode=yes -o ConnectTimeout=5 "$h" true 2>/dev/null && { echo "$h: OK"; exit 0; }
  sleep 3
done
echo "$h: not OK"; exit 1

