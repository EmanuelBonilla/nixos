#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"
n=${1:-0}
# swaync doesn't expose easy list; show latest via swaync-client -s? fallback to empty.
# Best effort: use swaync-client --subscribe-waybar style not available; use count only.
echo ""
