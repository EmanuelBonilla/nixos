#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
l=${1:?}
r=$("$(dirname "$0")/audio-sink-r-get.sh")
if command -v pactl &>/dev/null; then
  pactl set-sink-volume @DEFAULT_SINK@ "${l}%" "${r}%"
fi
eww -c "$EWW_DIR" update sink_l="$l" 2>/dev/null || true
