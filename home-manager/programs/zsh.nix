{ config, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      cca = "cc -Wall -Wextra -Werror";
      rm = "trash";
      tailscale-login = "sudo tailscale up --login-server https://headscale.juke.fr/";
      ls = "eza";
      ll = "eza -l";
      cat = "bat";
    };
    history = {
      size = 10000;
    };

    zplug = {
      enable = false;
      plugins = [
        # {
        #   name = "dracula/zsh";
        #   tags = [ "as:theme" ];
        # }
      ];
    };

    oh-my-zsh = {
      enable = true;
      theme = "bureau";
    };

    # initExtra = ''
    #   eval "$(oh-my-posh init zsh --config https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/dracula.omp.json)"
    # '';
    initExtra = ''
      pfetch
      function in_nix_shell() {
        if [ ! -z ''${IN_NIX_SHELL+x} ]; then 
          echo "[ nix-shell]";
        fi
        if [ ! -z ''${CONTAINER_ID+x} ]; then 
          echo "[ $CONTAINER_ID]";
        fi
       }
      PROMPT="\$(in_nix_shell)$PROMPT"
    '';

    envExtra = ''
      if [ -e $HOME/.nix-profile/etc/profile.d/nix.sh ]; then . $HOME/.nix-profile/etc/profile.d/nix.sh; fi # added by Nix installer
    '';
  };

  home.sessionPath = [ "$HOME/.local/bin" ];
}
