{
  config,
  pkgs,
  lib,
  hostname,
  username,
  customPkgs,
  funcheck,
  ...
}:
let
  minTools = with pkgs; [
    tldr
    ncdu
    pfetch-rs
    trash-cli
    tmux
    perl
    openssh
    diffutils
    patch
    findutils
    diffstat
    gnugrep
    gnused
    gawk
    coreutils
    ncurses
    xclip
    unrar
    entr
    man-pages
    man-pages-posix
    zip
    unzip
    pkg-config
    sysstat
    devbox
    vim-full
    rustlings
    patchelf
    file
    killall
    argparse
    eza
    screen
  ];
  tools = with pkgs; [
    # TOOLS
    hexyl
    radare2
    boinc
    python311Packages.fontforge
  ];
  minDevTools = with pkgs; [
    # C/C++ DEV
    clang-tools
    lldb
    lld
    valgrind
    norminette
    stdenv
    gnumake
    libbsd
    clang
    gdb
    vscode-extensions.ms-vscode.cpptools
    vscode-extensions.vadimcn.vscode-lldb
    # funcheck.packages.${pkgs.system}.default # no workie
  ];
  hyprland = with pkgs; [
    waybar # Status bar
    wofi # Application launcher
    dunst # Notification daemon
    swww # Wallpaper daemon
    grim # Screenshot utility
    slurp # Screen area selection
    wl-clipboard # Clipboard utilities
    swaylock-effects # Screen locker
    swayidle # Idle management daemon
    wlsunset # Day/night gamma adjustment
    brightnessctl # Brightness control
    pamixer # PulseAudio CLI
    gvfs
    yazi
    ueberzugpp
    nerdfonts
    alacritty
    pavucontrol
    xfce.thunar
    fontforge
    hyprpanel
    nwg-look
    libsForQt5.qt5ct
    themechanger
    dracula-theme
    dracula-qt5-theme
    dracula-icon-theme
    python312Packages.gpustat
    # pywal
    power-profiles-daemon
    grimblast
    gpu-screen-recorder
    hyprpicker
    hyprsunset
    hypridle
    btop
    matugen
    numix-cursor-theme
    pywalfox-native
    pywal16
    imagemagick
    rofi-wayland
  ];
  devTools = with pkgs; [
    # PYTHON DEV
    python3
    python311Packages.pip
    python311Packages.python-lsp-server

    # JS DEV
    nodejs_20 # LTS
    nodePackages.typescript-language-server
    yarn

    # BASH DEV
    nodePackages.bash-language-server

    # HTML/CSS/JSON DEV
    vscode-langservers-extracted

    # DOCKER DEV
    docker-compose-language-service
    dockerfile-language-server-nodejs

    # MARKDOWN DEV
    markdown-oxide

    # NIX DEV
    nil

    # RUST DEV
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy

    # JAVA DEV
    jdt-language-server

    # YAML DEV
    yaml-language-server

    # TOML
    taplo

    # LUA
    lua-language-server
  ];
  guiApps = with pkgs; [
    # TOOLS
    nvtopPackages.full
    gnomeExtensions.pop-shell

    # GUI APPS
    ghidra
    firefox
    discord
    protonvpn-gui
    bambu-studio
    spotify
    kdePackages.krdc
    vlc
    xournalpp
    reaper
    vcv-rack
    vscode
    code-cursor
    obs-studio
    vesktop
    jetbrains.clion
  ];
  guiGames = with pkgs; [
    # GAMES
    mangohud
    gamemode
    prismlauncher
    moonlight-qt
    wowup-cf
    protontricks
  ];
in
{
  # IMPORTS
  imports = [ ./programs ];

  home.username = username;
  home.homeDirectory =
    if hostname == "localhost" then "/data/data/com.termux.nix/files/home" else "/home/${username}";

  home.packages =
    minTools
    ++ tools
    ++ minDevTools
    ++ [
      customPkgs.python311Packages.c-formatter-42
      customPkgs.python311Packages.header42
    ]
    ++ devTools
    ++ lib.optionals (
      hostname == "nixos-home" || hostname == "nixos-thinkpad" || hostname == "nixos-vm"
    ) hyprland
    ++ lib.optionals (
      hostname == "nixos-home" || hostname == "nixos-thinkpad" || hostname == "nixos-vm"
    ) guiApps
    ++ lib.optionals (hostname == "nixos-home" || hostname == "nixos-thinkpad") guiGames;

  home.sessionVariables = {
    EDITOR = "hx";
    BROWSER = "firefox";
    PYTHONPATH = "${customPkgs.python311Packages.c-formatter-42}/lib/python3.11/site-packages:$PYTHONPATH";
  };

  # programs.bash = {
  #   enable = true;
  #   initExtra = ''
  #     . "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
  #   '';
  # };

  home.file = {
    ".local/bin" = {
      source = ./scripts;
      recursive = true;
    };
    ".vimrc" = {
      source = ./configs/vimrc;
    };
    ".config/alacritty/alacritty.toml" = {
      source = ./configs/alacritty.toml;
    };
    ".config/wallpaper.png" = {
      source = ./configs/wallpaper.png;
    };
    ".config/gtk-3.0/gtk.css" = {
      source = ./configs/gtk.css;
    };
    ".config/gtk-4.0/gtk.css" = {
      source = ./configs/gtk.css;
    };
    ".config/rofi/config.rasi" = {
      source = ./configs/config.rasi;
    };
    # Pywal16 stuff
    ".config/wal/templates/colors-gtk.css" = {
      source = ./configs/pywal16/colors-gtk.css;
    };
    ".config/wal/templates/colors-qt5ct.conf" = {
      source = ./configs/pywal16/colors-qt5ct.conf;
    };
    ".config/wal/templates/colors-hyprland.conf" = {
      source = ./configs/pywal16/colors-hyprland.conf;
    };
    ".config/wal/templates/colors-bat.tmTheme" = {
      source = ./configs/pywal16/colors-bat.tmTheme;
    };
    ".config/wal/templates/colors-discord.css" = {
      source = ./configs/pywal16/colors-discord.css;
    };
    ".config/wal/templates/colors-hyprpanel.json" = {
      source = ./configs/pywal16/colors-hyprpanel.json;
    };
    ".config/alacritty/colors.toml" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-alacritty.toml";
    };
    ".config/gtk-3.0/colors.css" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-gtk.css";
    };
    ".config/gtk-4.0/colors.css" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-gtk.css";
    };
    ".config/qt5ct/colors/pywal16.conf" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-qt5ct.conf";
    };
    ".config/hypr/colors.conf" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-hyprland.conf";
    };
    ".config/rofi/colors.rasi" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-rofi-dark.rasi";
    };
    ".config/bat/themes/pywal16.tmTheme" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-bat.tmTheme";
    };
    ".config/vesktop/themes/pywal16.css" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-discord.css";
    };
    ".cache/ags/hyprpanel/options.json" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-hyprpanel.json";
    };
  };

  home.activation = {
    generatePywalColors = lib.hm.dag.entryAfter ["writeBoundary"] ''
      PATH="${pkgs.imagemagick}/bin:$PATH" $DRY_RUN_CMD ${pkgs.pywal16}/bin/wal -i ${config.home.homeDirectory}/.config/wallpaper.png
      $DRY_RUN_CMD ${pkgs.pywalfox-native}/bin/pywalfox update
      if pgrep -f hyprpanel > /dev/null; then
        pkill -f hyprpanel
        sleep 1
      fi
      ${pkgs.screen}/bin/screen -dmS hyprpanel ${pkgs.hyprpanel}/bin/hyprpanel || true
    '';
  };

  programs.home-manager.enable = true;
  home.stateVersion = "24.11";
}
