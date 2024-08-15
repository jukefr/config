{ config, pkgs, ... }:

{
  programs.helix = {
    enable = true;
    settings = {
      theme = "dracula";
      editor = {
        bufferline = "multiple";
        indent-guides = {
          render = true;
        };
      };
    };
    languages.language = [
      {
        name = "nix";
        auto-format = true;
        formatter.command = "${pkgs.nixfmt-rfc-style}/bin/nixfmt";
        indent = {
          tab-width = 4;
          unit = "  ";
        };
      }
      {
        name = "c";
        indent = {
          tab-width = 4;
          unit = "  ";
        };
      }
    ];
  };
}
