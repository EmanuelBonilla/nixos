#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle 2>/dev/null || true
eww -c "$EWW_DIR" poll source_muted 2>/dev/null || true
