#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

slot="${1:-1}"
niri msg action focus-workspace "$slot" >/dev/null 2>&1 || true
