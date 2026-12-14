#!/usr/bin/env bash
# Détecte une connexion AWS VPN active via interface tun* UP
if ip link show type tun 2>/dev/null | grep -q "LOWER_UP"; then
  echo '{"text":" up","class":"connected","tooltip":"AWS VPN actif"}'
else
  echo '{"text":" down","class":"disconnected","tooltip":"AWS VPN inactif"}'
fi
