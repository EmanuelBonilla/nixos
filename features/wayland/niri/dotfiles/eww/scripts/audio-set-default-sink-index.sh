#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
line=$("$(dirname "$0")/audio-sink-n-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
id=${line%%|*}
wpctl set-default "$id" 2>/dev/null || true
eww -c "$EWW_DIR" poll sink_vol sink_l sink_r sink_name sink_muted \
  sink_n0 sink_n1 sink_n2 sink_n3 2>/dev/null || true
