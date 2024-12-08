{ config, lib, pkgs, hostname, username, system, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      (import ../../custom.nix { inherit config pkgs lib hostname username system; })
    ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda"; # or "nodev" for efi only

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      
    ];
  };
}

