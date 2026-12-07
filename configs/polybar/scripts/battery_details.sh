#!/bin/bash
BAT_INFO=$(acpi -b)
BAT_PERCENT=$(echo "$BAT_INFO" | awk '{print $4}' | tr -d ',')
BAT_STATE=$(echo "$BAT_INFO" | awk '{print $3}' | tr -d ',')

if [[ "$BAT_STATE" == "Charging" ]]; then
  TIME_REMAINING=$(echo "$BAT_INFO" | awk '{print $5}')
  notify-send "Batterie" "Charge : $BAT_PERCENT\nTemps restant : $TIME_REMAINING"
elif [[ "$BAT_STATE" == "Discharging" ]]; then
  TIME_REMAINING=$(echo "$BAT_INFO" | awk '{print $5}')
  notify-send "Batterie" "Décharge : $BAT_PERCENT\nTemps restant : $TIME_REMAINING"
else
  notify-send "Batterie" "Batterie pleine : $BAT_PERCENT"
fi
