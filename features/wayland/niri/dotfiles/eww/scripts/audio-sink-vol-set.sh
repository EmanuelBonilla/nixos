#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"

val=${1:?}
wpctl set-volume @DEFAULT_AUDIO_SINK@ "$(( val ))%" 2>/dev/null || true
eww -c "$EWW_DIR" update sink_vol="$val" 2>/dev/null || true
