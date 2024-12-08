{ pkgs, username, ... }:
{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  services.xserver = {
    enable = true;

    displayManager.gdm.enable = true;
  };

  # AutoLogin
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = username;

  # AutoLogin Fix
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  # Enable XDG portal
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

  # Enable polkit for privilege escalation
  security.polkit.enable = true;

  # Enable dbus
  services.dbus.enable = true;

  # Disk stuff
  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
