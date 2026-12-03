#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
command -v cliphist &>/dev/null || { echo "0"; exit 0; }
cliphist list 2>/dev/null | wc -l | tr -d ' '
