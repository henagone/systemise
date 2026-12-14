#!/usr/bin/env bash
# Switcher de fenêtres sway via wofi
swaymsg -t get_tree \
  | jq -r '.. | select(.type? == "con" and (.name? // "") != "") | "\(.id)\t\(.name)"' \
  | wofi --dmenu --prompt "Fenêtres" \
  | awk -F'\t' '{print $1}' \
  | xargs -I{} swaymsg "[con_id={}] focus"
