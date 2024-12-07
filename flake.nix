{
  description = "system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      mkSystem = { system, hostname, username ? "user" }: {
        ${hostname} = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./nixos/hosts/${hostname}/configuration.nix
            {
              _module.args = {
                inherit hostname;
                inherit username;
                inherit system;
              };
            }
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
                inherit hostname;
                inherit username;
                inherit system;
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
