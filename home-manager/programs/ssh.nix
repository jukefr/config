{ config, pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    extraConfig = ''
      Host oracle
        User user
        Hostname vps.juke.fr
        PasswordAuthentication no
        ForwardAgent yes
        RequestTTY yes
        RemoteCommand zsh
            	'';
  };
}
