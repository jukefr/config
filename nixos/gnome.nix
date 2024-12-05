{ ... }:
# let
#   username = import ../username.nix;
# in
{
  services.xserver = {
    enable = true;

    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;

    # AutoLogin
    displayManager.autoLogin.enable = true;
    # displayManager.autoLogin.user = username;
    displayManager.autoLogin.user = "user";
  };

  # AutoLogin Fix
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;
}
