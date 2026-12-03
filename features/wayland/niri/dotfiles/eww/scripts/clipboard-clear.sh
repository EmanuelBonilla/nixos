#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
command -v cliphist &>/dev/null || exit 0
cliphist wipe 2>/dev/null || true
eww -c "$EWW_DIR" poll clip_n0 clip_n1 clip_n2 clip_n3 clip_n4 clip_n5 clip_n6 clip_n7 clip_n8 clip_n9 clip_count 2>/dev/null || true
