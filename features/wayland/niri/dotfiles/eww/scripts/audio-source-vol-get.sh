#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
vol=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null | awk '/Volume:/ { printf "%.0f", $2 * 100; exit }')
echo "${vol:-0}"
