{
  pkgs,
  config,
  inputs,
  ...
}:

{
  programs.helix = {
    enable = true;
    package = inputs.helix-master.packages.${pkgs.system}.default;
    settings = {
      theme = "base16_default";
      editor = {
        bufferline = "multiple";
        indent-guides = {
          render = true;
        };
        soft-wrap = {
          enable = true;
        };
        file-picker = {
          git-ignore = false;
          hidden = false;
        };
        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "error";
        };
      };
      keys = {
        normal = {
          # space.w = ":w";
          space.q = ":wq";
          space.space = ":fmt";
        };
      };
    };
    languages.language = [
      {
        name = "nix";
        # auto-format = true;
        formatter.command = "${pkgs.nixfmt-rfc-style}/bin/nixfmt";
        indent = {
          tab-width = 4;
          unit = "\t";
        };
      }
      {
        name = "c";
        formatter.command = "${config.home.homeDirectory}/.local/bin/42-formatter-helix";
        formatter.args = [ "%{buffer_name}" ];
        indent = {
          tab-width = 4;
          unit = "\t";
        };
      }
      {
        name = "cpp";
        formatter.command = "${config.home.homeDirectory}/.local/bin/42-formatter-helix";
        formatter.args = [ "%{buffer_name}" ];
        indent = {
          tab-width = 4;
          unit = "\t";
        };
      }
    ];
  };
}
