{ config, pkgs, lib, hostname, username, system, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      (import ../../custom.nix { inherit pkgs config lib hostname username system; })
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users."${username}" = {
    isNormalUser = true;
    description = username;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };
}
