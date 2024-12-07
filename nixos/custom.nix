{ config, lib, pkgs, hostname, username, system, ... }:

{
  imports =
    [
      (import ./acme.nix { inherit pkgs lib hostname username system; })
      (import ./tailscale.nix { inherit pkgs lib hostname username system; })
      (import ./printing.nix { inherit pkgs lib hostname username system; })
    ]
    ++ lib.optionals (hostname == "nixos-home" || hostname == "nixos-thinkpad") [
      # (import ./plasma.nix { inherit pkgs lib hostname username system; })
      (import ./gnome.nix { inherit pkgs lib hostname username system; })
      (import ./steam.nix { inherit pkgs lib hostname username system; })
      (import ./sunshine.nix { inherit pkgs lib hostname username system; })
      (import ./pipewire.nix { inherit pkgs lib hostname username system; })
      (import ./fix_gpu_test.nix { inherit pkgs lib hostname username system; })
    ]
    ++ lib.optionals (hostname == "nixos-oracle") [
      (import ./headscale.nix { inherit pkgs lib hostname username system; })
      (import ./minecraft.nix { inherit pkgs lib hostname username system; })
    ];


  # Hostname Config
  networking.nameservers = [
    "1.1.1.1"
    "9.9.9.9"
  ];
  environment.variables = {
    HOSTNAME = hostname;
  };

  # Allow Unfree
  nixpkgs.config.allowUnfree = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.openssh.settings.PermitRootLogin = "no";
  services.openssh.settings.PasswordAuthentication = false;
  users.users."${username}" = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEw2w2QRlsB+7vF473xIgR9Iu9Hfppomv8/vChi0km0/ contact@juke.fr"
    ];
  };

  # Virt-Manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Virtualbox
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ username ];

  # Trusted Users
  nix.settings.trusted-users = [
    "root"
    username
    "@wheel"
  ];

  # Nvidia
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
