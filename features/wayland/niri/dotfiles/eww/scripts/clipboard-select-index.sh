#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
command -v cliphist &>/dev/null || exit 0
line=$(cliphist list 2>/dev/null | sed -n "$((idx + 1))p") || exit 0
[[ -z "$line" ]] && exit 0
printf '%s\n' "$line" | cliphist decode | wl-copy
eww -c "$EWW_DIR" close-all 2>/dev/null || true
