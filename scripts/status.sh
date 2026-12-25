#!/usr/bin/env bash
check='echo "active, free space: $(df -hP ~ | awk "NR==2 {print \$4}"),$(uptime | sed "s/.*load/ load/")"'

echo "homelab: $(bash -c "$check")"
for h in PC1 macbook; do
  res="$(ssh -o BatchMode=yes -o ConnectTimeout=5 "$h" "$check" 2>/dev/null)" || wynik="unreachable"
  echo "$h: $res"
done
