{ config, pkgs, ... }:

{
  imports = [
    ./git.nix
    ./zsh.nix
    ./helix.nix
  ];
}
