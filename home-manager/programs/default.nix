{ isGui, ... }:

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
    # ./vim.nix
    (if isGui then ./hyprland.nix else null)
    # ./waybar.nix
  ];
}
