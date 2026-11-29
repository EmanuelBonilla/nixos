{
  description = "NixOs Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixos25_05.url = "github:nixos/nixpkgs?ref=nixos-25.05";
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    opencode-nix = {
      url = "github:dan-online/opencode-nix";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvlt = {
      url = "github:noema-rs/nvlt/v0.1.54";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-float-sticky = {
      url = "github:probeldev/niri-float-sticky";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs-browser = {
      url = "github:noema-rs/nixpkgs-browser/v0.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";

      mkHost =
        { hostName }:
        let
          hostDir = ./hosts/${hostName};
          hostVars = import (hostDir + "/vars.nix");
        in
        nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = { inherit inputs hostVars; };

          modules = [
            (import (hostDir + "/default.nix"))

            (
              { pkgs, ... }:
              {
                nixpkgs.config.allowUnfree = true;
                environment.systemPackages = with pkgs; [
                  neovim
                  git
                  gh
                  cargo-make
                ];
              }
            )

            home-manager.nixosModules.home-manager
            (
              { lib, ... }:
              let
                users = hostVars.users or [ ];

                mkUserHomePath = u: ./users + "/${u}/home/default.nix";

                requirePath =
                  p:
                  assert lib.assertMsg (builtins.pathExists p) "Missing Home Manager module: ${toString p}";
                  p;

                mkHmUser =
                  u:
                  let
                    p = requirePath (mkUserHomePath u);
                  in
                  {
                    name = u;
                    value = import p;
                  };
              in
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;
                home-manager.backupFileExtension = "bak";
                home-manager.extraSpecialArgs = { inherit inputs hostVars; };
                home-manager.users = builtins.listToAttrs (map mkHmUser users);
              }
            )
          ];
        };
    in
    {
      nixosConfigurations = {
        "atdf15" = mkHost { hostName = "atdf15"; };
        "leno-idea3" = mkHost { hostName = "leno-idea3"; };
        "wsl-atdf15" = mkHost { hostName = "wsl-atdf15"; };
        "samd-e1" = mkHost { hostName = "samd-e1"; };
        # template = mkHost { hostName = "template"; };
      };
    };
}
