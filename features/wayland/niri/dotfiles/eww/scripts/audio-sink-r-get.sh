#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
def=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null | awk '/Volume:/ { printf "%.0f", $2 * 100; exit }'); def=${def:-0}
if command -v pactl &>/dev/null; then
  v=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | awk 'match($0,/front-right:[^\/]*\/ *([0-9]+)%/,m){print m[1]; exit} match($0,/([0-9]+)%/,m){print m[1]; exit}')
  echo "${v:-$def}"; exit 0
fi
echo "$def"
