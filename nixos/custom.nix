{ config, lib, ... }:

# let
#   home-manager-source = builtins.fetchTarball {
#     url = "https://github.com/nix-community/home-manager/archive/release-24.11.tar.gz";
#   };
# in
{
  imports =
    [
      # (import "${home-manager-source}/nixos")
      ./acme.nix
      ./tailscale.nix
      ./printing.nix
    ]
    # ++ lib.optionals (config.hostname == "nixos-home" || config.hostname == "nixos-thinkpad") [
    ++ [
      # ./plasma.nix
      ./gnome.nix
      ./steam.nix
      ./sunshine.nix
      ./pipewire.nix
      ./fix_gpu_test.nix
    ];
    # ++ lib.optionals (config.hostname == "nixos-oracle") [
    #   ./headscale.nix
    #   ./minecraft.nix
    # ];

  # Home Manager Config
  # home-manager.users."${username}" =
  #   { pkgs, ... }:
  #   {
  #     imports = [ ../home-manager/home.nix ];
  #   };

  # Hostname Config
  networking.nameservers = [
    "1.1.1.1"
    "9.9.9.9"
  ];
  environment.variables = {
    HOSTNAME = config.networking.hostName;
  };

  # Allow Unfree
  nixpkgs.config.allowUnfree = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.openssh.settings.PermitRootLogin = "no";
  services.openssh.settings.PasswordAuthentication = false;
  users.users.user = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEw2w2QRlsB+7vF473xIgR9Iu9Hfppomv8/vChi0km0/ contact@juke.fr"
    ];
  };

  # Virt-Manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Virtualbox
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "user" ];

  # Trusted Users
  nix.settings.trusted-users = [
    "root"
    "user"
    "@wheel"
  ];

  # Nvidia
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
