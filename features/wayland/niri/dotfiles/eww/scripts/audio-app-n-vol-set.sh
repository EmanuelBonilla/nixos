#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
val=${2:-0}
line=$("$(dirname "$0")/audio-app-n-get.sh" "$idx")
[[ -z "$line" ]] && exit 0
id=${line%%|*}
wpctl set-volume "$id" "$(( val ))%" 2>/dev/null || true
