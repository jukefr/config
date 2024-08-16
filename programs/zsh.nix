{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ll = "ls -l";
      update = "home-manager switch";
      cca = "cc -Wall -Wextra -Werror";
    };
    history = {
      size = 10000;
      # path = "${config.xdg.dataHome}/zsh/history";
    };

    zplug = {
      enable = true;
      plugins = [
        { name = "dracula/zsh"; tags = [ "as:theme" ]; }
      ];
    };

    oh-my-zsh = {
      enable = true;
      # plugins = [ "git" "thefuck" ];
      theme = "robbyrussell";
    };

    # initExtra = ''
    #   eval "$(oh-my-posh init zsh --config https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/dracula.omp.json)"
    # '';
  };
}
