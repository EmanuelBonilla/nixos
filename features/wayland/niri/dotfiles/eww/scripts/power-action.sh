#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"

action=${1:?}
cfg=(-c "$EWW_DIR")
eww "${cfg[@]}" close-all 2>/dev/null || true

case "$action" in
  logout) niri msg action quit ;;
  suspend) loginctl suspend ;;
  reboot) systemctl reboot ;;
  poweroff) systemctl poweroff ;;
  *) exit 1 ;;
esac
