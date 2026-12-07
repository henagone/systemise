#!/bin/bash
DEVICE_NAME=$(pamixer --get-default-sink | awk -F'"' '{print $4}' | grep -v '^$')
VOLUME=$(pamixer --get-volume)
MUTED=$(pamixer --get-mute)

if [[ "$MUTED" == "true" ]]; then
  MUTE_STATUS="Muet"
else
  MUTE_STATUS="Actif"
fi

notify-send "Volume - Haut-parleur" \
  "Device: $DEVICE_NAME\nVolume: $VOLUME%\nStatut: $MUTE_STATUS"
