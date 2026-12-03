#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
command -v cliphist &>/dev/null || exit 0
id=$(cliphist list 2>/dev/null | sed -n "$((idx + 1))p" | cut -f1) || exit 0
[[ -z "$id" ]] && exit 0
cliphist delete "$id" 2>/dev/null || true
eww -c "$EWW_DIR" poll clip_n0 clip_n1 clip_n2 clip_n3 clip_n4 clip_n5 clip_n6 clip_n7 clip_n8 clip_n9 clip_count 2>/dev/null || true
