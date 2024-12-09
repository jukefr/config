{ isGui, lib, ... }:

{
  imports = [
    ./git.nix
    ./zsh.nix
    ./helix.nix
    ./btop.nix
    ./bat.nix
    ./aria2.nix
    ./fd.nix
    ./ripgrep.nix
    ./fastfetch.nix
    ./ssh.nix
  ] ++ lib.optionals isGui [
    ./hyprland.nix
  ];
}