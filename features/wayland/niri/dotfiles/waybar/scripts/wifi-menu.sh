#!/usr/bin/env bash
# Menú WiFi con fuzzel + NetworkManager (nmcli), anclado bajo el icono.
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
# shellcheck source=fuzzel-popup.sh
source "$SCRIPT_DIR/fuzzel-popup.sh"

CLICK_RX=${1:-50}
[[ "$CLICK_RX" =~ ^[0-9]+$ ]] || CLICK_RX=50
init_fuzzel_popup "$CLICK_RX"
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"
# shellcheck source=../../scripts/lib-wifi.sh
source "${XDG_CONFIG_HOME:-$HOME/.config}/niri/scripts/lib-wifi.sh"
IF=$(wifi_if || true)
[[ -n "$IF" ]] || { echo "No WiFi interface" >&2; exit 1; }

fuzzel_menu() {
  build_fuzzel 9 24 menu "$@"
}

fuzzel_secret() {
  build_fuzzel 1 24 input "$@"
}

truncate_ssid() {
  local s=$1
  if ((${#s} > 17)); then
    printf '%s…' "${s:0:16}"
  else
    printf '%s' "$s"
  fi
}

wifi_enabled() {
  [[ "$(nmcli -t -f WIFI general)" == "enabled" ]]
}

toggle_wifi() {
  if wifi_enabled; then
    nmcli radio wifi off
  else
    nmcli radio wifi on
    nmcli device wifi rescan ifname "$IF" 2>/dev/null || true
  fi
}

disconnect_wifi() {
  nmcli device disconnect "$IF" 2>/dev/null || true
}

connect_ssid() {
  local ssid=$1
  local active_ssid
  active_ssid=$(nmcli -t -f ACTIVE,SSID dev wifi list ifname "$IF" 2>/dev/null \
    | awk -F: '$1 == "yes" { print $2; exit }')
  if [[ "$active_ssid" == "$ssid" ]]; then
    return 0
  fi

  if nmcli device wifi connect "$ssid" ifname "$IF" 2>/dev/null; then
    return 0
  fi

  local pw
  pw=$(printf '' | fuzzel_secret --prompt "Contraseña:" --password) || return 0
  [[ -z "$pw" ]] && return 0
  nmcli device wifi connect "$ssid" password "$pw" ifname "$IF"
}

load_wifi_rows() {
  nmcli device wifi rescan ifname "$IF" 2>/dev/null || true
  sleep 0.35
  mapfile -t WIFI_ROWS < <(
    nmcli -t -f ACTIVE,SSID,SIGNAL,SECURITY dev wifi list ifname "$IF" 2>/dev/null \
      | awk -F: '$2 != "" { print $0 }'
  )
}

main_menu() {
  load_wifi_rows

  labels=()
  payloads=()

  if wifi_enabled; then
    labels+=("Apagar WiFi")
    payloads+=("toggle")
  else
    labels+=("Encender WiFi")
    payloads+=("toggle")
  fi

  labels+=("Desconectar")
  payloads+=("disconnect")

  if ((${#WIFI_ROWS[@]} > 0)); then
    labels+=("Redes")
    payloads+=("noop")

    local active ssid signal sec marker lock shown
    for row in "${WIFI_ROWS[@]}"; do
      IFS=: read -r active ssid signal sec <<<"$row"
      [[ -z "$ssid" ]] && continue
      shown=$(truncate_ssid "$ssid")
      if [[ "$active" == "yes" ]]; then
        marker="●"
      else
        marker="○"
      fi
      if [[ "$sec" != "--" && -n "$sec" ]]; then
        lock=" 󰌾"
      else
        lock=""
      fi
      labels+=("$marker $shown  ${signal}%$lock")
      payloads+=("connect:$ssid")
    done
  fi

  labels+=("Más opciones…")
  payloads+=("nmtui")

  local choice idx payload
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

  payload=${payloads[$idx]}
  case "$payload" in
    toggle) toggle_wifi ;;
    disconnect) disconnect_wifi ;;
    nmtui) exec kitty -e nmtui ;;
    noop) return 0 ;;
    connect:*) connect_ssid "${payload#connect:}" ;;
  esac
}

main_menu
