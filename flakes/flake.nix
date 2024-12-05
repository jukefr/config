{
  description = "system flake";

  inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-24.11";
    };
  };

  outputs = { self, nixpkgs, ... }: 
  let 
    lib = nixpkgs.lib;
  in {
    nixosConfigurations = {
      nixos-home = lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ../nixos/hosts/nixos-home/configuration.nix ];
      };
    };
  };
}
