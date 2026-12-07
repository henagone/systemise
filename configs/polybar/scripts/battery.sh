#!/bin/bash
BAT=$(acpi -b | awk '{print $4}' | tr -d ',')
if [[ "$(acpi -b | awk '{print $3}')" == "Charging," ]]; then
  echo "%{F#5e5e5e}%{F-} $BAT"
elif [[ "$(acpi -b | awk '{print $3}')" == "Discharging," ]]; then
  echo "%{F#5e5e5e}%{F-} $BAT"
else
  echo "%{F#5e5e5e}%{F-} $BAT"
fi
