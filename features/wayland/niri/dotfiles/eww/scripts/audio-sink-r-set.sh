#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
r=${1:?}
l=$("$(dirname "$0")/audio-sink-l-get.sh")
if command -v pactl &>/dev/null; then
  pactl set-sink-volume @DEFAULT_SINK@ "${l}%" "${r}%"
fi
eww -c "$EWW_DIR" update sink_r="$r" 2>/dev/null || true
