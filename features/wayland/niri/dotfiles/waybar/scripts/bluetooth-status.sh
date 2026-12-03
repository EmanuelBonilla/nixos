#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

if ! bluetoothctl show 2>/dev/null | grep -q "Powered: yes"; then
  printf '{"text":"BT OFF","class":"off","tooltip":"Bluetooth apagado\\nClic: panel BT"}'
  exit 0
fi

connected=$(bluetoothctl devices Connected 2>/dev/null | head -1)
if [[ -n "$connected" ]]; then
  name=$(bluetoothctl info "$(echo "$connected" | awk '{print $2}')" 2>/dev/null \
    | awk -F: '/Name:/ { sub(/^ /,"",$2); print $2; exit }')
  short=${name:0:12}
  printf '{"text":"BT","class":"on","tooltip":"BT: %s\\nClic: panel"}' "${short:-Conectado}"
else
  printf '{"text":"BT","class":"idle","tooltip":"Bluetooth\\nClic: panel"}'
fi
