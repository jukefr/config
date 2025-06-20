{
  config,
  hostname,
  lib,
  isGui,
  inputs,
  pkgs,
  ...
}:

lib.mkIf isGui {
  wayland.windowManager.hyprland = {
    enable = true;
    #plugins = [
    #  inputs.hyprland-plugins.packages.${pkgs.system}.hyprbars
    #];
    settings = {
      "source" = "colors.conf";

      "$mod" = "ALT";

      misc = {
        middle_click_paste = false;
      };

      monitor =
        if hostname == "nixos-home" then
          [
            "DP-6,3440x1440@60,0x-1440,1"
            "DP-5,3440x1440@60,0x0,1"
          ]
        else if hostname == "nixos-vm" then
          [ "Virtual-1,1920x1080@59.95,0x0,1" ]
        else if hostname == "nixos-thinkpad" then
          [
            "DP-1,2560x1440@59.95,0x-1440,1"
            "eDP-1,1366x768@60,597x0,1"
          ]
        else
          [ ];

      exec-once = [
        "udiskie"
        "hyprpanel"
        # "dunst"
        "swww init"
        "swww img ~/.config/wallpaper.png"
        "pywalfox install && pywalfox start"
        "wlsunset -l 48.864716 -L 2.349014"
      ];

      bind = [
        "$mod, Return, exec, alacritty"
        "$mod, X, exec, hyprlock"
        "$mod, Z, exec, ~/.local/bin/lock"
        "$mod, Q, killactive"
        "$mod SHIFT, M, exit"
        "$mod, Space, togglefloating"
        "$mod, D, exec, rofi -show drun"
        "$mod, P, pseudo"
        "$mod, J, togglesplit"

        "$mod, mouse:272, movewindow"

        # Move focus with Alt + Vim keys
        "$mod, h, movefocus, l"
        "$mod, l, movefocus, r"
        "$mod, k, movefocus, u"
        "$mod, j, movefocus, d"

        # Move windows with Alt + Shift + Vim keys
        "$mod SHIFT, h, movewindow, l"
        "$mod SHIFT, l, movewindow, r"
        "$mod SHIFT, k, movewindow, u"
        "$mod SHIFT, j, movewindow, d"

        # Resize windows with Alt + Ctrl + Vim keys
        "$mod CTRL, h, resizeactive, -20 0"
        "$mod CTRL, l, resizeactive, 20 0"
        "$mod CTRL, k, resizeactive, 0 -20"
        "$mod CTRL, j, resizeactive, 0 20"

        # Switch workspaces
        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"
        "$mod, 6, workspace, 6"
        "$mod, 7, workspace, 7"
        "$mod, 8, workspace, 8"
        "$mod, 9, workspace, 9"

        # Move active window to workspace
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
        "$mod SHIFT, 6, movetoworkspace, 6"
        "$mod SHIFT, 7, movetoworkspace, 7"
        "$mod SHIFT, 8, movetoworkspace, 8"
        "$mod SHIFT, 9, movetoworkspace, 9"

        # Screenshots
        "$mod, S, exec, grim -g \"$(slurp)\" - | wl-copy"
        "$mod SHIFT, S, exec, grim -g \"$(slurp)\""
      ];

      general = {
        gaps_in = 5;
        gaps_out = 20;
        border_size = 2;
        # "col.active_border" = "rgba(bd93f9ee) rgba(bd93f9ee) 45deg";
        # "col.inactive_border" = "rgba(595959aa)";
        layout = "dwindle";
      };

      decoration = {
        rounding = 10;
        blur = {
          enabled = true;
          size = 3;
          passes = 1;
          new_optimizations = true;
        };
        active_opacity = 0.98;
        inactive_opacity = 0.90;
        dim_inactive = true;
        dim_strength = 0.2;
      };

      animations = {
        enabled = true;
        bezier = "myBezier, 0.05, 0.9, 0.1, 1.05";
        animation = [
          "windows, 1, 7, myBezier"
          "windowsOut, 1, 7, default, popin 80%"
          "border, 1, 10, default"
          "fade, 1, 7, default"
          "workspaces, 1, 6, default"
        ];
      };

      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };

      # master = {
      #   new_is_master = true;
      # };

      gestures = {
        workspace_swipe = true;
      };

      windowrulev2 = [
        "nofocus,class:^$,title:^$,xwayland:1,floating:1,fullscreen:0,pinned:0"
      ];
    };
  };
}
