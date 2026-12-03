#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
command -v swaync-client &>/dev/null || exit 0
command -v fuzzel &>/dev/null || exit 0
count=$(swaync-client -c -sw 2>/dev/null || echo 0)
dnd=$(swaync-client -D -sw 2>/dev/null || echo false)
[[ "$dnd" == "true" ]] && dnd_label="DND: on" || dnd_label="DND: off"
choice=$(printf '%s\n' "$dnd_label" "Close all (${count})" | fuzzel -d -p 'Notifications> ' --width 28 --lines 2 --anchor center) || exit 0
case "$choice" in
  "DND: on"|"DND: off") swaync-client -d -sw ;;
  "Close all"*) swaync-client -C -sw ;;
esac
eww -c "$EWW_DIR" close-all 2>/dev/null || true
