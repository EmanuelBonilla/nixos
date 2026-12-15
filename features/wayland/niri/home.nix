{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    swaybg
    awww
    waybar
    swaylock
    eww
    fuzzel
    libnotify
    jq
    inputs.niri-float-sticky.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.configFile = {
    "niri".source = ./dotfiles/niri;
    "waybar".source = ./dotfiles/waybar;
    "eww".source = ./dotfiles/eww;
    "fuzzel/fuzzel.ini".source = ./dotfiles/fuzzel/fuzzel.ini;
    "fuzzel/waybar-popup.ini".source = ./dotfiles/fuzzel/waybar-popup.ini;
  };

  services.cliphist.enable = true;
  services.swaync = {
    enable = true;
    settings = {
      # Timeout in seconds
      timeout = 5;
      timeout-low = 3;
      timeout-critical = 0;
      widgets = [ "title" "dnd" "notifications" ];
    };
    style = ''
      * { font-family: "Maple Mono NF", monospace; border-radius: 0; box-shadow: none; }
      .control-center { background: #2b2b2b; border: 1px solid #444444; padding: 8px; }
      .widget-title, .widget-dnd, .widget-label { color: #cccccc; background: transparent; }
      .widget-title > button, .widget-dnd > switch { background: #3c3c3c; color: #cccccc; border: 1px solid #444444; border-radius: 0; }
      .widget-title > button:hover { background: #ffffff; color: #2b2b2b; }
      .notification-row { outline: none; margin: 4px 0; }
      .notification { background: #3c3c3c; border: 1px solid #444444; border-radius: 0; padding: 0; }
      .notification-content { background: transparent; color: #cccccc; padding: 8px; }
      .summary { color: #ffffff; font-weight: 500; }
      .time, .body { color: #cccccc; }
      .close-button { background: #3c3c3c; color: #cccccc; border-radius: 0; border: 1px solid #444444; }
      .close-button:hover { background: #ffffff; color: #2b2b2b; }
      .notification-default-action, .notification-action { background: transparent; color: #cccccc; border-radius: 0; }
      .notification-default-action:hover, .notification-action:hover { background: #444444; }
    '';
  };
}
