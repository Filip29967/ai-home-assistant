#!/usr/bin/env bash

# Forced command for the Home Assistant buttons key (see authorized_keys).
# Only the exact names below are allowed, everything else is refused.
# HA gives up after 60 seconds, so every action is stopped after 55.
cd "$(dirname "$0")/.." || exit 1
run() { timeout 55 "$@"; }

case "$SSH_ORIGINAL_COMMAND" in
  wake_pc1)           run ./scripts/wakeup.sh PC1 ;;
  sleep_pc1)          run ./scripts/sleep.sh PC1 ;;
  poweroff_pc1)       run ./scripts/poweroff.sh PC1 ;;
  sleep_macbook)      run ./scripts/sleep.sh macbook ;;
  docker_start_pc1)   run ./scripts/service.sh start docker PC1 ;;
  docker_stop_pc1)    run ./scripts/service.sh stop docker PC1 ;;
  docker_restart_pc1) run ./scripts/service.sh restart docker PC1 ;;
  status)             run ./scripts/status.sh ;;
  goodnight)
    rc=0
    for h in PC1 macbook; do
      if timeout 25 ./scripts/sleep.sh "$h"; then echo "$h: OK"; else echo "$h: not OK"; rc=1; fi
    done
    exit "$rc" ;;
  *) echo "Not allowed"; exit 1 ;;
esac
