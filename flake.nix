{
  description = "system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager/release-25.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-on-droid.url = "github:nix-community/nix-on-droid/release-24.05";
    nix-on-droid.inputs.nixpkgs.follows = "nixpkgs";
    nix-on-droid.inputs.home-manager.follows = "home-manager";

    custom-nixpkgs.url = "github:jukefr/nixpkgs";

    funcheck.url = "github:froz42/funcheck";
    funcheck.inputs.nixpkgs.follows = "nixpkgs";

    hyprpanel.url = "github:Jas-SinghFSU/HyprPanel/955eed6c60a3ea5d6b0b1b8b7086cffbae984277";
    hyprpanel.inputs.nixpkgs.follows = "nixpkgs";

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";

    config-colors.url = "git+https://codeberg.org/juke/config-colors.git";
    config-colors.inputs.nixpkgs.follows = "nixpkgs";

    binary-ninja-nix.url = "github:jchv/nix-binary-ninja";
    binary-ninja-nix.inputs.nixpkgs.follows = "nixpkgs";

    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";
    hyprland-plugins.url = "github:hyprwm/hyprland-plugins";
    hyprland-plugins.inputs.hyprland.follows = "hyprland";

    tidalcycles-nix.url = "github:mitchmindtree/tidalcycles.nix";
    tidalcycles-nix.inputs.nixpkgs.follows = "nixpkgs";

    musnix.url = "github:musnix/musnix";
    musnix.inputs.nixpkgs.follows = "nixpkgs";

    helix-master.url = "github:helix-editor/helix/master";
    helix-master.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      custom-nixpkgs,
      funcheck,
      hyprpanel,
      nix-on-droid,
      spicetify-nix,
      config-colors,
      binary-ninja-nix,
      hyprland,
      hyprland-plugins,
      tidalcycles-nix,
      musnix,
      helix-master,
    }@inputs:
    let
      mkSystem =
        {
          system ? "x86_64-linux",
          hostname ? "nixos",
          username ? "user",
          isGui ? false,
        }:
        {
          ${hostname} = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = {
              inherit
                hostname
                username
                system
                isGui
                inputs
                ;
            };
            modules = [
              ./nixos/hosts/${hostname}/configuration.nix
              ./nixos/custom.nix
              inputs.musnix.nixosModules.musnix
            ];
          };
        };

      mkHome =
        {
          system ? "x86_64-linux",
          hostname ? "nixos",
          username ? "user",
          isGui ? false,
        }:
        {
          "${username}@${hostname}" = home-manager.lib.homeManagerConfiguration {
            pkgs = import nixpkgs {
              inherit system;
              overlays = [
                hyprpanel.overlay
                (final: prev: {
                  unstable = import inputs.nixpkgs-unstable {
                    system = prev.system;
                    config.allowUnfree = true;
                  };
                })
              ];
              config.allowUnfree = true;
            };
            modules = [ ./home-manager/home.nix ];
            extraSpecialArgs = {
              inherit
                hostname
                username
                system
                isGui
                inputs
                ;
            };
          };
        };

      mkNixOnDroid =
        {
          system ? "aarch64-linux",
          hostname ? "localhost",
          username ? "nix-on-droid",
          isGui ? false,
        }:
        {
          "${username}@${hostname}" = nix-on-droid.lib.nixOnDroidConfiguration {
            pkgs = import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };
            modules = [
              ./nix-on-droid/configuration.nix
              {
                _module.args = {
                  inherit
                    hostname
                    username
                    system
                    isGui
                    inputs
                    ;
                };
              }
            ];
          };
        };
      systems = [
        # Home
        {
          hostname = "nixos-home";
          system = "x86_64-linux";
          username = "user";
          isGui = true;
        }
        # VM
        {
          hostname = "nixos-vm";
          system = "x86_64-linux";
          username = "user";
          isGui = true;
        }
        # Oracle VPS
        {
          hostname = "nixos-oracle";
          system = "aarch64-linux";
          username = "user";
          isGui = false;
        }
        # Phone
        {
          hostname = "localhost";
          system = "aarch64-linux";
          username = "nix-on-droid";
          isGui = false;
        }
        # Laptop
        {
          hostname = "nixos-thinkpad";
          system = "x86_64-linux";
          username = "user";
          isGui = true;
        }
      ];
    in
    {
      nixosConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkSystem host)) { } systems;
      homeConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkHome host)) { } systems;
      nixOnDroidConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkNixOnDroid host)) { } systems;
    };
}
