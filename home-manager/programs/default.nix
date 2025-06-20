{
  hostname,
  username,
  system,
  isGui,
  config,
  lib,
  pkgs,
  config-colors,
  inputs,
  ...
}:

{
  imports = [
    (import ./git.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./zsh.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./helix.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        inputs
        ;
    })
    (import ./btop.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./bat.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./aria2.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./fd.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./ripgrep.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./fastfetch.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./ssh.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    (import ./hyprland.nix {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        inputs
        ;
    })
    (import ./spicetify.nix {
      inherit
        lib
        isGui
        inputs
        pkgs
        config-colors
        ;
    })
    (import ./binary-ninja.nix {
      inherit
        lib
        isGui
        inputs
        pkgs
        ;
    })
    (import ./vim.nix {
      inherit
        lib
        isGui
        inputs
        pkgs
        ;
    })
  ];
}
