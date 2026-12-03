#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
command -v cliphist &>/dev/null || exit 0
command -v fuzzel &>/dev/null || exit 0
sel=$(cliphist list 2>/dev/null | fuzzel -d -p 'Clipboard> ' --width 64 --lines 12 --anchor center) || exit 0
[[ -z "$sel" ]] && exit 0
printf '%s\n' "$sel" | cliphist decode | wl-copy
eww -c "$EWW_DIR" close-all 2>/dev/null || true
