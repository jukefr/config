{ config, ... }:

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
      rm = "trash";
      tailscale-login = "sudo tailscale up --login-server https://headscale.juke.fr/";
      "42header" = "MAIL=\"kjullien@student.42.fr\" USER=\"kjullien\" python /home/user/Documents/juke/42header-python/42header.py";
      "42header-watch" = "ls **/*.* | entr -s 'MAIL=\"kjullien@student.42.fr\" USER=\"kjullien\" python /home/user/Documents/juke/42header-python/42header.py $0'";
      "42run" = "ls *.c | entr -s -c 'norminette && cc -Wall -Wextra -Werror -o main ./*.c && echo \"===START===\" && ./main && echo \"===END===\" && rm main'";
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
    '';

    envExtra = 
      "if [ -e ${config.home.homeDirectory}/.nix-profile/etc/profile.d/nix.sh ]; then . ${config.home.homeDirectory}/.nix-profile/etc/profile.d/nix.sh; fi # added by Nix installer";

  };
}
