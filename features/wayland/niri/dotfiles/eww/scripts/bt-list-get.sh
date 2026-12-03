#!/usr/bin/env bash
# Row: kind|mac|name|connected(yes/no)  kind=paired|other
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}

device_line() {
  local kind=$1 mac=$2
  local name conn
  name=$(bluetoothctl info "$mac" 2>/dev/null | awk -F: '/Name:/ { sub(/^ /,"",$2); print $2; exit }')
  [[ -z "$name" ]] && name=$mac
  conn=$(bluetoothctl info "$mac" 2>/dev/null | awk -F: '/Connected:/ { gsub(/ /,"",$2); print $2; exit }')
  printf '%s|%s|%s|%s\n' "$kind" "$mac" "$name" "${conn:-no}"
}

mapfile -t lines < <(
  declare -A paired_macs=()
  while read -r _ mac _; do
    [[ -z "${mac:-}" ]] && continue
    paired_macs[$mac]=1
    device_line paired "$mac"
  done < <(bluetoothctl devices Paired 2>/dev/null)

  while read -r _ mac _; do
    [[ -z "${mac:-}" ]] && continue
    [[ -n "${paired_macs[$mac]:-}" ]] && continue
    device_line other "$mac"
  done < <(bluetoothctl devices 2>/dev/null)
)

((${#lines[@]} > idx)) && echo "${lines[$idx]}" || echo ""
