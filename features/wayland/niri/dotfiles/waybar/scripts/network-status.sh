#!/usr/bin/env bash
# Salida solo texto (sin iconos Nerd Font) estilo dwm.
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"
# shellcheck source=../../scripts/lib-wifi.sh
source "${XDG_CONFIG_HOME:-$HOME/.config}/niri/scripts/lib-wifi.sh"
IF=$(wifi_if || true)

if [[ -n "$IF" ]]; then
  line=$(nmcli -t -f ACTIVE,SSID,SIGNAL dev wifi list ifname "$IF" 2>/dev/null \
    | awk -F: '$1 == "yes" { print $2 "|" $3; exit }')

  if [[ -n "$line" ]]; then
    essid=${line%%|*}
    signal=${line##*|}
    ip=$(nmcli -t -f IP4.ADDRESS dev show "$IF" 2>/dev/null | head -1 | cut -d: -f2 | cut -d/ -f1)
    printf '{"text":"NET %s%%","class":"connected","tooltip":"%s\\n%s · %s\\nClic: menú WiFi"}' \
      "$signal" "$essid" "$IF" "${ip:-?}"
    exit 0
  fi
fi

# Ethernet (any connected ethernet device)
eth=$(nmcli -t -f DEVICE,TYPE,STATE device status 2>/dev/null \
  | awk -F: '$2 == "ethernet" && $3 == "connected" { print $1; exit }')
if [[ -n "$eth" ]]; then
  ip=$(nmcli -t -f IP4.ADDRESS dev show "$eth" 2>/dev/null | head -1 | cut -d: -f2 | cut -d/ -f1)
  printf '{"text":"NET","class":"ethernet","tooltip":"Ethernet\\n%s · %s\\nClic: menú"}' "$eth" "${ip:-?}"
  exit 0
fi

printf '{"text":"NET --","class":"disconnected","tooltip":"Sin conexión\\nClic: menú WiFi"}'
