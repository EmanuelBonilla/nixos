{ pkgs, ... }:
{
  programs.dconf.enable = true;

  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = with pkgs.obs-studio-plugins; [
      droidcam-obs
    ];
  };

  programs.evolution.enable = true;

  services.gnome.gnome-keyring.enable = true;
}
