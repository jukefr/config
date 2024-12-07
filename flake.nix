{
  description = "system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    home-manager.url = "github:nix-community/home-manager/release-24.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    custom-nixpkgs.url = "github:jukefr/nixpkgs/1c3b7302c0ffb3b7f172a794f9119b543d07e6b5";
  };

  outputs = { self, nixpkgs, home-manager, custom-nixpkgs }:
    let
      mkSystem = { system, hostname, username ? "user" }: {
        ${hostname} = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit hostname username system;
            customPkgs = import custom-nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };
          };
          modules = [
            ./nixos/hosts/${hostname}/configuration.nix
          ];
        };
      };

      mkHome = { system, hostname, username ? "user" }: {
        "${username}@${hostname}" = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          modules = [ 
            ./home-manager/home.nix
            {
              _module.args = {
                inherit hostname username system;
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
      ];
    in
    {
      nixosConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkSystem host)) {} systems;
      homeConfigurations = nixpkgs.lib.foldl' (acc: host: acc // (mkHome host)) {} systems;
    };
}
