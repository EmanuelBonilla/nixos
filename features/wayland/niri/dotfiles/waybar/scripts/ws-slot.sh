#!/usr/bin/env bash
# Waybar custom module: one of nine workspace slots (1-9).
# Siempre muestra el número; el workspace activo lleva la clase ws-active.
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

slot="${1:-1}"
case "$slot" in
  1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9) ;;
  *) exit 0 ;;
esac

# Workspace activo/enfocado (idx) en la salida actual
active=$(niri msg -j workspaces 2>/dev/null \
  | jq -r '[.[] | select(.is_active or .is_focused) | .idx][0] // empty')

classes="ws-btn"
if [[ "$active" == "$slot" ]]; then
  classes="ws-btn ws-active"
fi

printf '{"text":"%s","class":"%s","tooltip":"Workspace %s"}' "$slot" "$classes" "$slot"
