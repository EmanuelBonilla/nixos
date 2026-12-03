#!/usr/bin/env bash
# Waybar 0.15 cannot filter tray items (no ignore-list in this build).
# Hide Blueman tray icon at the app level instead.

set -euo pipefail
export PATH="/run/current-system/sw/bin:${HOME}/.nix-profile/bin:${PATH:-/usr/bin:/bin}"

if command -v dconf &>/dev/null; then
  # Blueman: keep applet (agent/DBus), disable tray plugins
  dconf write org.blueman.general.plugin-list \
    "['!StatusIcon', '!StatusNotifierItem', 'DiscvHCIP', 'DiscvPANU', 'Headset', 'NEPSupport', 'AutoConnect', 'RecentConnections', 'PowerManager', 'ShowConnected', 'TransferService']" \
    2>/dev/null || true
  systemctl --user restart app-blueman@autostart.service 2>/dev/null || true
fi

sleep 1
pkill -x blueman-tray 2>/dev/null || true
