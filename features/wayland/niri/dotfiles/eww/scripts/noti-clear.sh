#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
swaync-client -C -sw 2>/dev/null || true
eww -c "$EWW_DIR" poll noti_count noti_n0 noti_n1 noti_n2 noti_n3 noti_n4 noti_n5 noti_n6 noti_n7 2>/dev/null || true
