#!/usr/bin/env bash
choice=$(printf "󰍃 Fermer la session\n󰤄 Veille\n󰜉 Redémarrer\n⏻ Éteindre" \
  | wofi --dmenu --prompt "" --lines 4 --width 220)

case "$choice" in
  *"Fermer la session") swaymsg exit ;;
  *"Veille")            systemctl suspend ;;
  *"Redémarrer")        systemctl reboot ;;
  *"Éteindre")          systemctl poweroff ;;
esac
