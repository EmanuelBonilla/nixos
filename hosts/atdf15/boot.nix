{ pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Sin menú del bootloader (Space/Esc sigue mostrándolo)
  boot.loader.timeout = 0;

  # Initrd con systemd: necesario para un splash limpio
  boot.initrd.systemd.enable = true;
  boot.initrd.verbose = false;
  boot.consoleLogLevel = 0;

  # Tu iGPU es Intel (hybrid con NVIDIA): cargarla temprano evita parpadeos
  # (si `lspci -k | grep -A3 VGA` dice "xe" en vez de "i915", cambialo)
  boot.initrd.kernelModules = [ "i915" ];

  # Logo del fabricante (BGRT, viene de la firmware UEFI)
  boot.plymouth = {
    enable = true;
    theme = "bgrt";
  };

  boot.kernelParams = [
    "quiet"
    "splash"
    "loglevel=3"
    "vt.global_cursor_default=0"
    "rd.systemd.show_status=false"
    "rd.udev.log_level=3"
    "udev.log_priority=3"
    "systemd.show_status=false"
  ];
}
