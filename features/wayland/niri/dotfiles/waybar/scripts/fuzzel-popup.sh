#!/usr/bin/env bash
# Posiciona fuzzel bajo el icono de Waybar (ancla arriba-derecha al clic).
set -euo pipefail

export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

: "${WAYBAR_HEIGHT:=42}"
: "${WAYBAR_POPUP_MODULE_WIDTH:=72}"

_fuzzel_config() {
  printf '%s' "${XDG_CONFIG_HOME:-$HOME/.config}/fuzzel/waybar-popup.ini"
}

_output_width() {
  local w
  w=$(niri msg -j focused-output 2>/dev/null | jq -r '.logical.width // empty' 2>/dev/null || true)
  if [[ -n "$w" && "$w" =~ ^[0-9]+$ ]]; then
    printf '%s' "$w"
  else
    printf '1920'
  fi
}

_pointer_x() {
  local cx="" out

  if out=$(niri msg -j pointer 2>/dev/null); then
    cx=$(jq -r '.location.x // empty' <<<"$out" 2>/dev/null || true)
  fi

  if [[ -z "$cx" && -n "${DISPLAY:-}" ]] && command -v xdotool &>/dev/null; then
    cx=$(xdotool getmouselocation --shell 2>/dev/null | awk -F= '/^X=/{print $2; exit}')
  fi

  [[ -n "$cx" ]] || return 1
  printf '%s' "${cx%%.*}"
}

_fuzzel_x_margin() {
  local rx=${1:-50}
  local from_right=${WAYBAR_POPUP_FROM_RIGHT:-120}
  local screen_w mod_w click_x x_margin

  [[ "$rx" =~ ^[0-9]+$ ]] || rx=50

  screen_w=$(_output_width)

  if click_x=$(_pointer_x); then
    :
  else
    mod_w=${WAYBAR_POPUP_MODULE_WIDTH}
    click_x=$(( screen_w - from_right + mod_w * rx / 100 ))
  fi

  x_margin=$(( screen_w - click_x ))
  (( x_margin < 8 )) && x_margin=8
  (( x_margin > screen_w - 160 )) && x_margin=$(( screen_w - 160 ))

  printf '%s' "$x_margin"
}

declare -g FUZZEL_POPUP_X_MARGIN=""

init_fuzzel_popup() {
  local rx=${1:-50}
  FUZZEL_POPUP_X_MARGIN=$(_fuzzel_x_margin "$rx")
}

build_fuzzel() {
  local lines=$1
  local width=$2
  local mode=${3:-menu}
  shift 3

  if [[ -z "$FUZZEL_POPUP_X_MARGIN" ]]; then
    init_fuzzel_popup 50
  fi

  local extra=()
  if [[ "$mode" == menu ]]; then
    extra+=(--hide-prompt --minimal-lines --only-match)
  fi

  fuzzel --dmenu \
    --config "$(_fuzzel_config)" \
    --override=main.anchor=top-right \
    --override=main.hide-before-typing=false \
    --anchor top-right \
    --x-margin "$FUZZEL_POPUP_X_MARGIN" \
    --y-margin "$WAYBAR_HEIGHT" \
    --layer overlay \
    --lines "$lines" \
    --width "$width" \
    --no-icons \
    "${extra[@]}" \
    "$@"
}
