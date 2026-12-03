#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"
: "${WAYBAR_HEIGHT:=36}"

win=${1:?window}
screen_w=$(niri msg -j focused-output 2>/dev/null | jq -r '.logical.width // 1920' 2>/dev/null || echo 1920)
[[ "$screen_w" =~ ^[0-9]+$ ]] || screen_w=1920

case "$win" in
  brightness-popup) w=240; anchor_x=$((screen_w - 430)) ;;
  audio-popup)      w=320; anchor_x=$((screen_w - 390)) ;;
  bt-popup)         w=300; anchor_x=$((screen_w - 330)) ;;
  wifi-popup)       w=280; anchor_x=$((screen_w - 290)) ;;
  notifications-popup) w=360; anchor_x=$((screen_w - 170)) ;;
  clipboard-popup)  w=320; anchor_x=$((screen_w - 220)) ;;
  *)                w=280; anchor_x=$((screen_w / 2)) ;;
esac

# right margin from screen right edge for top-right anchored eww window
x=$((screen_w - anchor_x - w/2))
x=$((x + 20))
y=0
(( x < 8 )) && x=8
(( x > screen_w - w - 8 )) && x=$((screen_w - w - 8))
(( y < 0 )) && y=0

printf '%s %s
' "$x" "$y"
