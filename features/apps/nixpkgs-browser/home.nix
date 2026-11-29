{ inputs, pkgs, ... }:
{
  home.packages = [
    inputs.nixpkgs-browser.packages.${pkgs.stdenv.hostPlatform.system}.nixpkgs-browser
  ];
}
