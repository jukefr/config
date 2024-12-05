{
  description = "system flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # home-manager.url = "github:nix-community/home-manager";
    # home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    # { nixpkgs, home-manager, ... }:
    { nixpkgs, ... }:
    {
      nixosConfigurations = {
        nixos-home = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ../nixos/hosts/nixos-home/configuration.nix
            # home-manager.nixosModules.home-manager
            # {
              # home-manager.useGlobalPkgs = true;
              # home-manager.useUserPackages = true;
              # home-manager.users.user = import ../home-manager/home.nix;
            # }
          ];
        };
      };
    };
}
