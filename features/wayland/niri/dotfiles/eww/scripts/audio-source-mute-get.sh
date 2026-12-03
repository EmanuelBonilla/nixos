#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
line=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null || echo "")
[[ "$line" == *MUTED* ]] && echo true || echo false
