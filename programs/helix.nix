{ config, pkgs, ... }:

{
  programs.helix = {
    enable = true;
    settings = {
      theme = "dracula";
    };
    languages.language = [
      {
        name = "nix";
        auto-format = true;
        formatter.command = "${pkgs.nixfmt-rfc-style}/bin/nixfmt";
      }
    ];
  };
}
