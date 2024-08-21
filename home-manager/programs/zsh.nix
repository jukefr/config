{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      ll = "ls -l";
      update = "nix-channel --update && home-manager switch";
      system-update = "sudo nix-channel --update && sudo nixos-rebuild switch";
      cca = "cc -Wall -Wextra -Werror";
      vim = "hx";
      vi = "hx";
      nvim = "hx";
      lvim = "hx";
      cat = "bat";
      rm = "trash";
      tailscale-login = "sudo tailscale up --login-server https://headscale.juke.fr/";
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
      theme = "afowler";
    };

    # initExtra = ''
    #   eval "$(oh-my-posh init zsh --config https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/dracula.omp.json)"
    # '';
    initExtra = ''
      pfetch
    '';
  };
}
