{ pkgs, ... }:
let
  mimeDefaults = desktop: types:
    builtins.listToAttrs (
      map (mime: {
        name = mime;
        value = [ desktop ];
      }) types
    );

  imageMimeTypes = [
    "image/bmp"
    "image/gif"
    "image/jpeg"
    "image/jpg"
    "image/pjpeg"
    "image/png"
    "image/tiff"
    "image/webp"
    "image/avif"
    "image/heif"
    "image/heic"
    "image/svg+xml"
  ];

  zenMimeTypes = [
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "x-scheme-handler/chrome"
    "text/html"
    "text/xml"
    "application/xml"
    "application/rdf+xml"
    "application/rss+xml"
    "application/xhtml+xml"
    "application/xhtml_xml"
    "application/pdf"
    "application/epub+zip"
    "application/x-extension-htm"
    "application/x-extension-html"
    "application/x-extension-shtml"
    "application/x-extension-xhtml"
    "application/x-extension-xht"
  ];

  officeMimeTypes = [
    "application/msword"
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
    "application/vnd.oasis.opendocument.text"
    "application/rtf"
    "application/vnd.ms-excel"
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
    "application/vnd.oasis.opendocument.spreadsheet"
    "text/csv"
    "application/vnd.ms-powerpoint"
    "application/vnd.openxmlformats-officedocument.presentationml.presentation"
    "application/vnd.oasis.opendocument.presentation"
  ];

  vlcMimeTypes = [
    "video/mp4"
    "video/webm"
    "video/x-matroska"
    "video/quicktime"
    "video/x-msvideo"
    "audio/mpeg"
    "audio/mp4"
    "audio/flac"
    "audio/ogg"
    "audio/x-wav"
  ];

  nvimMimeTypes = [
    "text/plain"
    "text/markdown"
  ];

  steamMimeTypes = [
    "x-scheme-handler/steam"
    "x-scheme-handler/steamlink"
  ];
in
{
  home.packages = with pkgs; [
    kitty
    vlc
    onlyoffice-desktopeditors
    brightnessctl
    playerctl
    proton-vpn
    gimp
    imv
    qalculate-gtk
    thunar
    vesktop
    signal-desktop
    librewolf
    brave
  ];

  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.apple-cursor;
    name = "macOS";
    size = 40;
  };

  xdg.desktopEntries.imv = {
    name = "imv";
    genericName = "Image Viewer";
    comment = "Lightweight image viewer for Wayland";
    exec = "imv %F";
    icon = "imv";
    terminal = false;
    categories = [
      "Graphics"
      "2DGraphics"
      "Viewer"
    ];
    mimeType = imageMimeTypes;
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      mimeDefaults "imv.desktop" imageMimeTypes
      // mimeDefaults "zen.desktop" zenMimeTypes
      // mimeDefaults "onlyoffice-desktopeditors.desktop" officeMimeTypes
      // mimeDefaults "vlc.desktop" vlcMimeTypes
      // mimeDefaults "nvim.desktop" nvimMimeTypes
      // mimeDefaults "steam.desktop" steamMimeTypes
      // {
        "inode/directory" = [ "thunar.desktop" ];
        "x-scheme-handler/discord" = [ "vesktop.desktop" ];
        "x-scheme-handler/sgnl" = [ "signal.desktop" ];
        "x-scheme-handler/signalcaptcha" = [ "signal.desktop" ];
      };
  };
}
