export PATH="/run/current-system/sw/bin:${HOME}/.nix-profile/bin:${PATH:-/usr/bin:/bin}"
# pactl (pipewire-pulse client); on Nix add pkgs.pulseaudio if missing after rebuild/login
if ! command -v pactl &>/dev/null; then
  for p in /run/current-system/sw/bin/pactl "${HOME}/.nix-profile/bin/pactl"; do
    [[ -x "$p" ]] && export PATH="$(dirname "$p"):$PATH" && break
  done
fi
EWW_DIR="${EWW_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/eww}"
# shellcheck source=../../scripts/lib-wifi.sh
source "${XDG_CONFIG_HOME:-$HOME/.config}/niri/scripts/lib-wifi.sh"
