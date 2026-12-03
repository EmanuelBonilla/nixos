#!/usr/bin/env bash
set -euo pipefail
dev=${BACKLIGHT_DEVICE:-intel_backlight}
if [ -d "/sys/class/backlight/$dev" ]; then
  cur=$(cat "/sys/class/backlight/$dev/brightness")
  max=$(cat "/sys/class/backlight/$dev/max_brightness")
  awk "BEGIN { if ($max>0) printf \"%.0f\", ($cur/$max)*100; else print 0 }"; exit 0
fi
if command -v brightnessctl &>/dev/null; then
  brightnessctl -m 2>/dev/null | awk -F, '{gsub(/%/,"",$4); print $4+0; exit}'; exit 0
fi
echo 0
