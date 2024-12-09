{
  description = "system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";

    home-manager.url = "github:nix-community/home-manager/release-24.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-on-droid.url = "github:nix-community/nix-on-droid/release-24.05";
    nix-on-droid.inputs.nixpkgs.follows = "nixpkgs";
    nix-on-droid.inputs.home-manager.follows = "home-manager";

    custom-nixpkgs.url = "github:jukefr/nixpkgs";

    funcheck.url = "github:froz42/funcheck";
    funcheck.inputs.nixpkgs.follows = "nixpkgs";
    funcheck.flake = true;

    hyprpanel.url = "github:Jas-SinghFSU/HyprPanel";

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";
  
    config-colors.url = "git+https://codeberg.org/juke/config-colors.git";
    config-colors.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      custom-nixpkgs,
      funcheck,
      hyprpanel,
      nix-on-droid,
      spicetify-nix,
      config-colors
    }:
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
                ;
              customPkgs = import custom-nixpkgs {
                inherit system;
                config.allowUnfree = true;
              };
            };
            modules = [
              ./nixos/hosts/${hostname}/configuration.nix
              ./nixos/custom.nix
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
              overlays = [ hyprpanel.overlay ];
              config.allowUnfree = true;
            };
            modules = [
              ./home-manager/home.nix
            ];
            extraSpecialArgs = {
              inherit
                hostname
                username
                system
                isGui
                funcheck
                spicetify-nix
                config-colors
                ;
              customPkgs = import custom-nixpkgs {
                inherit system;
                config.allowUnfree = true;
              };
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
                    funcheck
                    ;
                  customPkgs = import custom-nixpkgs {
                    inherit system;
                    config.allowUnfree = true;
                  };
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
      ];
    in
    {
      nixosConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkSystem host)) { } systems;
      homeConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkHome host)) { } systems;
      nixOnDroidConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkNixOnDroid host)) { } systems;
    };
}
