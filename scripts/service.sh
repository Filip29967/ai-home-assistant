#!/usr/bin/env bash
dir="$(dirname "$0")"
action="$1"; service="$2"; h="$3"

[ -z "$h" ] && { echo "Use: service.sh start|stop|restart SERVICE DEVICE"; exit 1; }
case "$action" in start|stop|restart) ;; *) echo "Unknown action: $action"; exit 1 ;; esac
case "$service" in docker) ;; *) echo "Forbiden service: $service"; exit 1 ;; esac

if ! ssh -o BatchMode=yes -o ConnectTimeout=5 "$h" true 2>/dev/null; then
  "$dir/wakeup.sh" "$h" || exit 1
fi

ssh "$h" sudo -n systemctl "$action" "$service" || { echo "$h: unsuccesfull: $action $service"; exit 1; }
echo "$h: $service is: $(ssh "$h" systemctl is-active "$service")"
