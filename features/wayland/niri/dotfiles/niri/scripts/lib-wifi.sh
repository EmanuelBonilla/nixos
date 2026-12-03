# Shared WiFi interface resolution. Source this file, then: IF=$(wifi_if)
# Override: WAYBAR_NETWORK_IF=wlan0

wifi_if() {
  if [[ -n "${WAYBAR_NETWORK_IF:-}" ]]; then
    printf '%s\n' "$WAYBAR_NETWORK_IF"
    return 0
  fi

  local ifname
  ifname=$(nmcli -t -f DEVICE,TYPE device status 2>/dev/null \
    | awk -F: '$2 == "wifi" { print $1; exit }')
  if [[ -n "$ifname" ]]; then
    printf '%s\n' "$ifname"
    return 0
  fi

  local path
  for path in /sys/class/net/*/wireless; do
    [[ -e "$path" ]] || continue
    printf '%s\n' "$(basename "$(dirname "$path")")"
    return 0
  done

  return 1
}
