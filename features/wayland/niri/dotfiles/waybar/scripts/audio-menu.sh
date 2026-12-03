#!/usr/bin/env bash
# Menú de audio con fuzzel + wpctl (PipeWire / WirePlumber).
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
# shellcheck source=fuzzel-popup.sh
source "$SCRIPT_DIR/fuzzel-popup.sh"

CLICK_RX=${1:-50}
[[ "$CLICK_RX" =~ ^[0-9]+$ ]] || CLICK_RX=50
init_fuzzel_popup "$CLICK_RX"
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

fuzzel_menu() {
  build_fuzzel 8 22 menu "$@"
}

pick() {
  local prompt=$1
  shift
  printf '%s\n' "$@" | fuzzel_menu --prompt "$prompt"
}

set_volume() {
  wpctl set-volume @DEFAULT_AUDIO_SINK@ "$1" 2>/dev/null || true
}

toggle_mute() {
  wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle 2>/dev/null || true
}

set_default_sink() {
  local id=$1
  wpctl set-default "$id" 2>/dev/null || true
}

build_sink_menu() {
  mapfile -t sink_lines < <(
    wpctl status 2>/dev/null \
      | awk '/^ ├─ Sinks:/,/^ ├─ Sources:/ {
          if (match($0, /^ │  (\*?[[:space:]]+)([0-9]+)\. (.+) +\[vol: ([0-9.]+)\]/, m)) {
            star = (m[1] ~ /\*/) ? "●" : "○"
            printf "%s\t%s\t%s\n", m[2], star " " m[3], m[4]
          }
        }'
  )

  if ((${#sink_lines[@]} == 0)); then
    notify-send -a waybar "Audio" "No hay salidas de audio." 2>/dev/null || true
    return 0
  fi

  local labels=()
  local ids=()
  local line id label vol
  for line in "${sink_lines[@]}"; do
    IFS=$'\t' read -r id label vol <<<"$line"
    labels+=("$label · vol ${vol}")
    ids+=("$id")
  done

  local choice idx
  choice=$(printf '%s\n' "${labels[@]}" | fuzzel_menu --prompt "") || return 0
  [[ -z "$choice" ]] && return 0

  idx=-1
  local i
  for i in "${!labels[@]}"; do
    if [[ "${labels[$i]}" == "$choice" ]]; then
      idx=$i
      break
    fi
  done
  [[ "$idx" -lt 0 ]] && return 0
  set_default_sink "${ids[$idx]}"
}

main_menu() {
  local muted
  muted=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || echo "")
  local mute_label="Silenciar"
  if [[ "$muted" == *MUTED* ]]; then
    mute_label="Activar sonido"
  fi

  local choice
  choice=$(pick "" \
    "$mute_label" \
    "25%" \
    "50%" \
    "75%" \
    "100%" \
    "Salida de audio…" \
    "Bluetooth…") || return 0
  [[ -z "$choice" ]] && return 0

  case "$choice" in
    *Silenciar*|*sonido*) toggle_mute ;;
    25%) set_volume "0.25" ;;
    50%) set_volume "0.50" ;;
    75%) set_volume "0.75" ;;
    100%) set_volume "1.0" ;;
    *Salida*) build_sink_menu ;;
    *Bluetooth*) exec blueman-manager ;;
  esac
}

main_menu
