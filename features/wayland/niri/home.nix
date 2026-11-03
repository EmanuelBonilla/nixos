{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    fuzzel
    swaybg
    waybar
    swaylock
    eww
    libnotify
    inputs.niri-float-sticky.packages.${pkgs.system}.default
  ];
  services.cliphist.enable = true;
  services.swaync = {
    enable = true;
    settings = {
      timeout = 0;
      timeout-low = 0;
      timeout-critical = 0;
    };
  };
}
