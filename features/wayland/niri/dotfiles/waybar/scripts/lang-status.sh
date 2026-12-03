#!/usr/bin/env bash
# Waybar custom module: active keyboard layout (niri).
# Salida solo texto (sin iconos Nerd Font) estilo dwm.
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

if ! json=$(niri msg -j keyboard-layouts 2>/dev/null); then
  jq -nc --arg t "?" --arg tt "Teclado: no disponible" \
    '{text: $t, class: "unknown", tooltip: $tt}'
  exit 0
fi

idx=$(jq -r '.current_idx // 0' <<<"$json")
name=$(jq -r --argjson i "$idx" '.names[$i] // "Unknown"' <<<"$json")

case "$name" in
  *English*) code="EN"; cls="en" ;;
  *Spanish*) code="ES"; cls="es" ;;
  *)         code="${name:0:2}"; code="${code^^}"; cls="other" ;;
esac

jq -nc --arg t "$code" --arg c "$cls" \
  --arg tt "Teclado: $name
Clic: cambiar idioma" \
  '{text: $t, class: $c, tooltip: $tt}'
