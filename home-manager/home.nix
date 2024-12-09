{
  config,
  pkgs,
  lib,
  hostname,
  username,
  isGui,
  system,
  customPkgs,
  funcheck,
  spicetify-nix,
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
    vim-full
    rustlings
    patchelf
    file
    killall
    argparse
    eza
    screen
    yazi
    hexyl
    radare2
    procps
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
    nixfmt-rfc-style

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
    ueberzugpp
    nerdfonts
    alacritty
    pavucontrol
    hyprpanel
    libsForQt5.qt5ct
    python312Packages.gpustat
    power-profiles-daemon
    grimblast
    gpu-screen-recorder
    hyprpicker
    hyprsunset
    hypridle
    btop
    matugen
    pywalfox-native
    pywal16
    imagemagick
    rofi-wayland
    glib
    xorg.xrdb
    udiskie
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
    vlc
    xournalpp
    reaper
    vcv-rack
    vscode
    code-cursor
    obs-studio
    vesktop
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
  # IMPORTS - conifig is calculated after all imports so you cant do conditionnals in imports
  imports = [
    (import ./programs {
      inherit
        hostname
        username
        system
        isGui
        config
        lib
        pkgs
        ;
    })
    spicetify-nix.homeManagerModules.default
  ];

  home.username = username;
  home.homeDirectory =
    if hostname == "localhost" then "/data/data/com.termux.nix/files/home" else "/home/${username}";

  home.packages =
    minTools
    ++ minDevTools
    ++ [
      customPkgs.python311Packages.c-formatter-42
      customPkgs.python311Packages.header42
    ]
    ++ lib.optionals isGui hyprland
    ++ lib.optionals isGui guiApps
    ++ lib.optionals isGui guiGames;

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
    ".config/alacritty/alacritty.toml" = lib.mkIf isGui {
      source = ./configs/alacritty.toml;
    };
    ".config/wallpaper.png" = lib.mkIf isGui {
      source = ./configs/wallpaper.png;
    };
    ".config/gtk-3.0/gtk.css" = lib.mkIf isGui {
      source = ./configs/gtk.css;
    };
    ".config/gtk-4.0/gtk.css" = lib.mkIf isGui {
      source = ./configs/gtk.css;
    };
    ".config/rofi/config.rasi" = lib.mkIf isGui {
      source = ./configs/config.rasi;
    };
    # Pywal16 stuff
    ".config/wal/templates/colors-gtk.css" = lib.mkIf isGui {
      source = ./configs/pywal16/colors-gtk.css;
    };
    ".config/wal/templates/colors-qt5ct.conf" = lib.mkIf isGui {
      source = ./configs/pywal16/colors-qt5ct.conf;
    };
    ".config/wal/templates/colors-hyprland.conf" = lib.mkIf isGui {
      source = ./configs/pywal16/colors-hyprland.conf;
    };
    ".config/wal/templates/colors-bat.tmTheme" = lib.mkIf isGui {
      source = ./configs/pywal16/colors-bat.tmTheme;
    };
    ".config/wal/templates/colors-discord.css" = lib.mkIf isGui {
      source = ./configs/pywal16/colors-discord.css;
    };
    ".config/wal/templates/colors-hyprpanel.json" = lib.mkIf isGui {
      source = ./configs/pywal16/colors-hyprpanel.json;
    };
    ".config/alacritty/colors.toml" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-alacritty.toml";
    };
    ".config/gtk-3.0/colors.css" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-gtk.css";
    };
    ".config/gtk-4.0/colors.css" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-gtk.css";
    };
    ".config/qt5ct/colors/pywal16.conf" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-qt5ct.conf";
    };
    ".config/hypr/colors.conf" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-hyprland.conf";
    };
    ".config/rofi/colors.rasi" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-rofi-dark.rasi";
    };
    ".config/bat/themes/pywal16.tmTheme" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-bat.tmTheme";
    };
    ".config/vesktop/themes/pywal16.css" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-discord.css";
    };
    ".cache/ags/hyprpanel/options.json" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors-hyprpanel.json";
    };
    ".Xresources" = lib.mkIf isGui {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.cache/wal/colors.Xresources";
    };
  };

  home.activation = lib.mkIf isGui {
    generatePywalColors = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      PATH="${pkgs.imagemagick}/bin:$PATH" $DRY_RUN_CMD ${pkgs.pywal16}/bin/wal -i ${config.home.homeDirectory}/.config/wallpaper.png
      if ${pkgs.procps}/bin/pgrep -f pywalfox > /dev/null; then
        $DRY_RUN_CMD ${pkgs.pywalfox-native}/bin/pywalfox update
      fi
      if [ -f ~/.Xresources ]; then
        ${pkgs.xorg.xrdb}/bin/xrdb -merge ~/.Xresources
      fi
    '';
  };

  programs.home-manager.enable = true;
  home.stateVersion = "24.11";
}
