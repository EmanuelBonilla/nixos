#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"

val=${1:?}
dev=${BACKLIGHT_DEVICE:-intel_backlight}
max=$(<"/sys/class/backlight/${dev}/max_brightness")
new=$(( val * max / 100 ))
(( new < 1 )) && new=1
(( new > max )) && new=$max

if [[ -w "/sys/class/backlight/${dev}/brightness" ]]; then
  printf '%s\n' "$new" >"/sys/class/backlight/${dev}/brightness"
elif command -v brightnessctl &>/dev/null; then
  brightnessctl --device="$dev" set "${val}%"
fi

eww -c "$EWW_DIR" update brightness="$val" 2>/dev/null || true
