#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
swaync-client -d -sw 2>/dev/null || true
eww -c "$EWW_DIR" poll noti_dnd 2>/dev/null || true
