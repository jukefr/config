{
  hostname,
  username,
  system,
  ...
}:
let
  username = import ../username.nix;
in
{
  services.xserver = {
    enable = true;
  };

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # AutoLogin
  # services.displayManager.autoLogin.enable = true;
  # services.displayManager.autoLogin.user = username;
}
