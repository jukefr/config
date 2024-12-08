{ ... }:

{
  programs.ssh = {
    enable = true;
    extraConfig = ''
      Host oracle
      User user
      Hostname nixos-oracle.net.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host thinkpad
      User user
      Hostname nixos-thinkpad.net.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host home
      User user
      Hostname nixos-home.net.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host phone
      Hostname localhost.net.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host vm
      User user
      Hostname nixos-vm.net.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

    '';
  };
}
