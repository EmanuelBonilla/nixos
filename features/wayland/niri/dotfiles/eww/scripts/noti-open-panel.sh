#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
eww -c "$EWW_DIR" close-all 2>/dev/null || true
swaync-client -t -sw 2>/dev/null || true
