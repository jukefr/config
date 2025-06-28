{ lib, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.firewall.allowedTCPPorts = [ 8000 6001 6002 22 80 443 ];
  services.openssh.settings.PermitRootLogin = lib.mkForce "yes";
  security.sudo = {
    extraRules = [{
      users=["user"];
      host="ALL";
      runAs="ALL";
      commands=["NOPASSWD: ALL"];
      }
    ];
  };
}
