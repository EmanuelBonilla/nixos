{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    swaybg
    waybar
    swaylock
    eww
    libnotify
    inputs.niri-float-sticky.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "Maple Mono NF:size=12";
        terminal = "kitty";
        prompt = "";
        layer = "overlay";
        anchor = "center";
        width = 40;
        lines = 10;
        "horizontal-pad" = 40;
        "vertical-pad" = 8;
        "inner-pad" = 4;
        "icons-enabled" = "yes";
        "sort-result" = "yes";
      };
      colors = {
        background = "1e1e2ee6";
        text = "cdd6f4ff";
        message = "a6adc8ff";
        prompt = "89b4faff";
        placeholder = "585b70ff";
        input = "cdd6f4ff";
        match = "cba6f7ff";
        selection = "313244f2";
        "selection-text" = "cdd6f4ff";
        "selection-match" = "89b4faff";
        border = "585b7099";
        counter = "6c7086ff";
      };
      border = {
        width = 2;
        radius = 12;
        "selection-radius" = 6;
      };
    };
  };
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
