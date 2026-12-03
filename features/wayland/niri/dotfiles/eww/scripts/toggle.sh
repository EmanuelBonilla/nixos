#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=env.sh
source "$(dirname "$0")/env.sh"

win=${1:?window name}
cfg=(-c "$EWW_DIR")

if eww "${cfg[@]}" active-windows 2>/dev/null | grep -q ": ${win}$"; then
  eww "${cfg[@]}" close-all 2>/dev/null || true
  exit 0
fi

eww "${cfg[@]}" close-all 2>/dev/null || true

anchor="top right"
pos=""
case "$win" in
  power-menu)
    anchor="top left"; pos="0x0" ;;
  brightness-popup|audio-popup|wifi-popup|bt-popup|clipboard-popup|notifications-popup)
    read -r x y < <("$(dirname "$0")/popup-pos.sh" "$win")
    pos="${x}x${y}" ;;
esac

eww "${cfg[@]}" open popup-dismiss
if [[ -n "$pos" ]]; then
  eww "${cfg[@]}" open "$win" --anchor "$anchor" --pos "$pos"
else
  eww "${cfg[@]}" open "$win"
fi
