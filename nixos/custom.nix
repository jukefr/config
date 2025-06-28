{
  config,
  lib,
  pkgs,
  hostname,
  username,
  system,
  isGui,
  inputs,
  ...
}:

{
  imports =
    [
      (import ./custom/acme.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/tailscale.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/printing.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
    ]
    ++ lib.optionals isGui [
      # (import ./custom/plasma.nix { inherit pkgs lib hostname username system; })
      # (import ./custom/gnome.nix { inherit pkgs lib hostname username system; })
      (import ./custom/hyprland.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/steam.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/sunshine.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/pipewire.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
    ]
    ++ lib.optionals (hostname == "nixos-home") [
      # (import ./custom/fix_gpu_test.nix { inherit pkgs lib hostname username system; })
      (import ./custom/nvidia.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
    ]
    ++ lib.optionals (hostname == "nixos-vm") [
      (import ./custom/qemu.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
    ]
    ++ lib.optionals (hostname == "nixos-oracle") [
      (import ./custom/headscale.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/traefik.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
      (import ./custom/minecraft.nix {
        inherit
          config
          pkgs
          lib
          hostname
          username
          system
          ;
      })
    ];

  users.users."${username}" = {
    isNormalUser = true;
    description = username;
    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd"
      "audio"
      "docker"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEw2w2QRlsB+7vF473xIgR9Iu9Hfppomv8/vChi0km0/ contact@juke.fr"
    ];
    shell = pkgs.zsh;
    ignoreShellProgramCheck = true;
  };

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

  # Virt-Manager
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  # Docker
  virtualisation.docker.enable = true;

  # Podman
  # virtualisation.containers.enable = true;
  # virtualisation.podman = {
    # enable = true;
    # dockerCompat = true;
    # defaultNetwork.settings.dns_enabled = true;
  # };

  # Virtualbox
  # virtualisation.virtualbox.host.enable = true;
  # users.extraGroups.vboxusers.members = [ username ];

  # Trusted Users
  nix.settings.trusted-users = [
    "root"
    username
    "@wheel"
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  hardware.graphics.enable = true;

  networking.hostName = hostname; # Define your hostname.

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Paris";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
  boot.kernelModules = [ "snd-virmidi" ];
  musnix.enable = true;

  system.stateVersion = "25.05"; # Did you read the comment?
}
