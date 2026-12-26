#!/usr/bin/env bash

# Installs the phone buttons in Home Assistant and stops the voice containers.
# Run with sudo, because the HA config belongs to root.
set -euo pipefail
[ "$(id -u)" = 0 ] || { echo "Run with sudo"; exit 1; }

src="$(cd "$(dirname "$0")" && pwd)"
ha="$src/../dane/homeassistant"
conf="$ha/configuration.yaml"
auth=/home/dino/.ssh/authorized_keys
key="$ha/.ssh/id_buttons"

cp "$src/ttt_buttons.yaml" "$src/ttt_dashboard.yaml" "$ha/"
[ -f "$key" ] || ssh-keygen -q -t ed25519 -N "" -C ha-buttons -f "$key"

if ! grep -q "ttt_buttons.yaml" "$conf"; then
  if grep -qE '^(homeassistant|lovelace):' "$conf"; then
    echo "configuration.yaml already has homeassistant: or lovelace:, add the buttons by hand"; exit 1
  fi
  cp -p "$conf" "$conf.bak"
  cat >> "$conf" <<'YAML'

homeassistant:
  packages:
    ttt_buttons: !include ttt_buttons.yaml

lovelace:
  dashboards:
    ttt-controls:
      mode: yaml
      title: Tripple T
      icon: mdi:remote
      show_in_sidebar: true
      filename: ttt_dashboard.yaml
YAML
  if ! docker exec docker-homeassistant-1 python -m homeassistant --script check_config -c /config; then
    mv "$conf.bak" "$conf"
    echo "Config check failed, configuration.yaml restored"; exit 1
  fi
fi

pub="$(cut -d' ' -f1,2 "$key.pub")"
if ! grep -qF "$pub" "$auth"; then
  [ -z "$(tail -c1 "$auth")" ] || echo >> "$auth"
  echo "restrict,from=\"127.0.0.1,::1\",command=\"/home/dino/ai-assistant/scripts/ha-button.sh\" $pub ha-buttons" >> "$auth"
fi

docker restart docker-homeassistant-1
docker stop lva-linux-voice-assistant-1 docker-whisper-1 docker-piper-1
echo "Done"
