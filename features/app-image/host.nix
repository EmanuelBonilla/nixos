{ pkgs, ... }:
{
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      libGL
      xorg.libX11
      xorg.libXcursor
      xorg.libXrandr
      gtk3
      glib
      cairo
      pango
      gdk-pixbuf
      harfbuzz
      fontconfig
      stdenv.cc.cc
      zlib
      udev
      openssl
    ];
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
