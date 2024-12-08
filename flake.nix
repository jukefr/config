{
  description = "system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";

    home-manager.url = "github:nix-community/home-manager/release-24.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    custom-nixpkgs.url = "github:jukefr/nixpkgs";

    funcheck.url = "github:froz42/funcheck";
    funcheck.inputs.nixpkgs.follows = "nixpkgs";
    funcheck.flake = true;

    hyprpanel.url = "github:Jas-SinghFSU/HyprPanel";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      custom-nixpkgs,
      funcheck,
      hyprpanel,
    }:
    let
      mkSystem =
        {
          system,
          hostname,
          username ? "user",
        }:
        {
          ${hostname} = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = {
              inherit hostname username system;
              customPkgs = import custom-nixpkgs {
                inherit system;
                config.allowUnfree = true;
              };
            };
            modules = [ ./nixos/hosts/${hostname}/configuration.nix ];
          };
        };

      mkHome =
        {
          system,
          hostname,
          username ? "user",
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
              {
                _module.args = {
                  inherit
                    hostname
                    username
                    system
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
        {
          hostname = "nixos-home";
          system = "x86_64-linux";
          username = "user";
        }
        {
          hostname = "nixos-vm";
          system = "x86_64-linux";
          username = "user";
        }
        {
          hostname = "nixos-oracle";
          system = "aarch64-linux";
          username = "user";
        }
      ];
    in
    {
      nixosConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkSystem host)) { } systems;
      homeConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkHome host)) { } systems;
    };
}
