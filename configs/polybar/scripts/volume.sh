#!/bin/bash
VOLUME=$(pamixer --get-volume)
MUTED=$(pamixer --get-mute)

if [[ "$MUTED" == "true" ]]; then
  echo "%{F#5e5e5e}%{F-}"
else
  echo "%{F#5e5e5e}%{F-} $VOLUME%"
fi
