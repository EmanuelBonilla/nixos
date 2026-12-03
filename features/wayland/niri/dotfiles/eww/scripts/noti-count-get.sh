#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"
c=$(swaync-client -c -sw 2>/dev/null || echo 0)
[[ "$c" =~ ^[0-9]+$ ]] || c=0
echo "$c"
