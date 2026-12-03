#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
line=$("$(dirname "$0")/audio-source-n-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
id=${line%%|*}
wpctl set-default "$id" 2>/dev/null || true
eww -c "$EWW_DIR" poll source_vol source_name source_muted \
  source_n0 source_n1 source_n2 source_n3 2>/dev/null || true
