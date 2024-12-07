{ pkgs, ... }:
{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Enable common Wayland programs
  environment.systemPackages = with pkgs; [
    waybar             # Status bar
    wofi               # Application launcher
    dunst             # Notification daemon
    swww              # Wallpaper daemon
    grim              # Screenshot utility
    slurp             # Screen area selection
    wl-clipboard      # Clipboard utilities
    swaylock-effects  # Screen locker
    swayidle          # Idle management daemon
    wlsunset          # Day/night gamma adjustment
    brightnessctl     # Brightness control
    pamixer           # PulseAudio CLI
  ];

  # Enable XDG portal
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

  # Enable polkit for privilege escalation
  security.polkit.enable = true;

  # Enable dbus
  services.dbus.enable = true;
}