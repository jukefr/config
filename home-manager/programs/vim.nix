{ pkgs, ... }:

{
  programs.vim = {
    enable = true;
    # package = pkgs.vim-full;
    # plugins = with pkgs.vimPlugins; [ vim-airline ];
    # settings = {
      # ignorecase = true;
    # };
    # extraConfig = ''
      # set mouse=a
    # '';
  };
}
