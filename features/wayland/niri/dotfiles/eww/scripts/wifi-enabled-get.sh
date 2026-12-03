#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
nmcli -t -f WIFI general 2>/dev/null | grep -q enabled && echo true || echo false
