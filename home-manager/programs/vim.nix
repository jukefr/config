{ pkgs, inputs, ... }:

{
  programs.vim = {
    enable = true;
    # package = pkgs.vim-full;
    plugins = [ inputs.tidalcycles-nix.packages.${pkgs.system}.vim-tidal ];
    # settings = {
    # ignorecase = true;
    # };
    # extraConfig = ''
    # set mouse=a
    # '';
  };
}
