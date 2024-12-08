{ ... }:

{
  programs.ssh = {
    enable = true;
    extraConfig = ''
      Host oracle
      User user
      Hostname nixos-oracle.hs.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host thinkpad
      User user
      Hostname nixos-thinkpad.hs.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host home
      User user
      Hostname nixos-home.hs.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host phone
      Hostname localhost.hs.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

      Host vm
      User user
      Hostname nixos-vm.hs.juke.fr
      PasswordAuthentication no
      ForwardAgent yes
      RequestTTY yes
      RemoteCommand zsh

    '';
  };
}
