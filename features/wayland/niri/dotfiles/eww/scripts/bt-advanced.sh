#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
export PATH="/run/current-system/sw/bin:${HOME}/.nix-profile/bin:${PATH:-/usr/bin:/bin}"
blueman-manager 2>/dev/null &
eww -c "$EWW_DIR" close-all 2>/dev/null || true
