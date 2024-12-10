{
  config,
  lib,
  pkgs,
  hostname,
  username,
  system,
  isGui,
  customPkgs,
  funcheck,
  ...
}:

{
  # Backup etc files instead of failing to activate generation if a file already exists in /etc
  environment.etcBackupExtension = ".bak";

  # Read the changelog before changing this value
  system.stateVersion = "24.05";

  # Set up nix for flakes
  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  # Set your time zone
  time.timeZone = "Europe/Paris";

  # Configure home-manager
  home-manager = {
    config = import ../home-manager/home.nix {
      inherit
        hostname
        username
        system
        isGui
        pkgs
        config
        lib
        customPkgs
        funcheck
        ;
    };
    backupFileExtension = "hm-bak";
    useGlobalPkgs = true;
  };
}
