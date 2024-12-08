{
  config,
  lib,
  pkgs,
  username,
  hostname,
  system,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    (import ../../custom.nix {inherit config pkgs lib hostname username system;})
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
    ];
  };
}
