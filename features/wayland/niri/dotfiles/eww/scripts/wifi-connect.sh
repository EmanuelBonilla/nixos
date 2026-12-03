#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
ssid=${1:?}
IF=$(wifi_if || true)
[[ -n "$IF" ]] || exit 1
if nmcli device wifi connect "$ssid" ifname "$IF" 2>/dev/null; then
  eww -c "$EWW_DIR" poll wifi_ssid 2>/dev/null || true
  exit 0
fi
pw=$(fuzzel --dmenu --password --prompt "Contraseña WiFi:" \
  --config "${XDG_CONFIG_HOME:-$HOME/.config}/fuzzel/waybar-popup.ini" 2>/dev/null) || exit 0
[[ -z "$pw" ]] && exit 0
nmcli device wifi connect "$ssid" password "$pw" ifname "$IF"
eww -c "$EWW_DIR" poll wifi_ssid 2>/dev/null || true
