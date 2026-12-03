#!/usr/bin/env bash
# WiFi apagado — modo avión. Salida solo texto (sin iconos).
set -euo pipefail

export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

wifi=$(nmcli -t -f WIFI general 2>/dev/null || echo enabled)

if [[ "$wifi" == "disabled" ]]; then
  printf '{"text":"AIR","class":"on","tooltip":"WiFi apagado\\nClic en el icono de red para encender"}'
else
  printf '{"text":""}'
fi
