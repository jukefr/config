{
  config,
  pkgs,
  lib,
  hostname,
  username,
  system,
  isGui,
  inputs,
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
    # vim-full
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
    tree
    wget
    ltrace
    inputs.tidalcycles-nix.packages.${pkgs.system}.superdirt-start
    inputs.tidalcycles-nix.packages.${pkgs.system}.superdirt-install
    inputs.tidalcycles-nix.packages.${pkgs.system}.default
    alsa-utils
    distrobox
    podman-compose
    gnome-boxes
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
    # vscode-extensions.ms-vscode.cpptools
    vscode-extensions.vadimcn.vscode-lldb
    inputs.funcheck.packages.${pkgs.system}.default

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
    dunst # Notification daemon
    swww # Wallpaper daemon
    grim # Screenshot utility
    slurp # Screen area selection
    wl-clipboard # Clipboard utilities
    brightnessctl # Brightness control
    pamixer # PulseAudio CLI
    gvfs
    ueberzugpp
    nerd-fonts.comic-shanns-mono
    alacritty
    pavucontrol
    hyprpanel
    libsForQt5.qt5ct
    python312Packages.gpustat
    power-profiles-daemon
    grimblast
    gpu-screen-recorder
    hyprpicker
    wlsunset
    hypridle
    hyprlock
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
    protonvpn-gui
    bambu-studio
    vlc
    xournalpp
    reaper
    vcv-rack
    vscode
    unstable.code-cursor
    obs-studio
    vesktop
    gimp-with-plugins
    unstable.bitwig-studio
    bottles
    simple-scan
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
  config-colors = {
    number = "1";
    parsed = inputs.config-colors.colors.${pkgs.system}.${config-colors.number};
    default = inputs.config-colors.packages.${pkgs.system}.default;
    colors = "${config-colors.default}/share/colors/${config-colors.number}";
    wallpaper = "${config-colors.default}/share/wallpapers/${config-colors.number}/wallpaper.png";
  };
in
{
  # IMPORTS - conifig is calculated after all imports so you cant do conditionnals in imports
  imports = [
    inputs.spicetify-nix.homeManagerModules.default
    # inputs.binary-ninja-nix.hmModules.binaryninja
    # inputs.hyprland.homeManagerModules.default
    (import ./programs {
      inherit
        config
        lib
        pkgs
        hostname
        username
        system
        isGui
        inputs
        config-colors
        ;
    })
  ];

  home.username = username;
  home.homeDirectory =
    if hostname == "localhost" then "/data/data/com.termux.nix/files/home" else "/home/${username}";

  home.packages =
    minTools
    ++ minDevTools
    ++ (with pkgs.python311Packages; [
      (inputs.custom-nixpkgs.legacyPackages.${system}.python311Packages.c-formatter-42)
      (inputs.custom-nixpkgs.legacyPackages.${system}.python311Packages.header42)
    ])
    ++ lib.optionals isGui hyprland
    ++ lib.optionals isGui guiApps
    ++ lib.optionals isGui guiGames;

  home.sessionVariables = {
    EDITOR = "hx";
    BROWSER = "firefox";
    PYTHONPATH = "${
      inputs.custom-nixpkgs.legacyPackages.${system}.python311Packages.c-formatter-42
    }/lib/python3.11/site-packages:$PYTHONPATH";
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
    ".config/hypr/revy" = {
      source = ./scripts/revy;
      recursive = true;
    };
    ".vimrc" = {
      source = ./configs/vimrc;
    };
    ".config/alacritty/alacritty.toml" = lib.mkIf isGui { source = ./configs/alacritty.toml; };
    ".config/wallpaper.png" = lib.mkIf isGui { source = config-colors.wallpaper; };
    ".config/gtk-3.0/gtk.css" = lib.mkIf isGui { source = ./configs/gtk.css; };
    ".config/gtk-4.0/gtk.css" = lib.mkIf isGui { source = ./configs/gtk.css; };
    ".config/rofi/config.rasi" = lib.mkIf isGui { source = ./configs/config.rasi; };
    ".config/alacritty/colors.toml" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-alacritty.toml";
    };
    ".config/gtk-3.0/colors.css" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-gtk.css";
    };
    ".config/gtk-4.0/colors.css" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-gtk.css";
    };
    ".config/qt5ct/colors/pywal16.conf" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-qt5ct.conf";
    };
    ".config/hypr/colors.conf" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-hyprland.conf";
    };
    ".config/rofi/colors.rasi" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-rofi-dark.rasi";
    };
    ".config/bat/themes/pywal16.tmTheme" = {
      source = "${config-colors.colors}/colors-bat.tmTheme";
    };
    ".config/vesktop/themes/pywal16.css" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-discord.css";
    };
    ".cache/ags/hyprpanel/options.json" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors-hyprpanel.json";
    };
    ".cache/wal/colors.json" = lib.mkIf isGui {
      source = "${config-colors.colors}/colors.json";
    };
    ".Xresources" = {
      source = "${config-colors.colors}/colors.Xresources";
    };
    ".config/hypr/hyprlock.conf" = lib.mkIf isGui { source = ./configs/hyprlock.conf; };
    ".config/.gitignore" = {
      source = ./configs/gitignore;
    };
  };

  # home.activation = lib.mkIf isGui {
  #   generatePywalColors = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
  #     if ${pkgs.procps}/bin/pgrep -f pywalfox > /dev/null; then
  #       $DRY_RUN_CMD ${pkgs.pywalfox-native}/bin/pywalfox update
  #     fi
  #     if [ -f ~/.Xresources ]; then
  #       ${pkgs.xorg.xrdb}/bin/xrdb -merge ~/.Xresources
  #     fi
  #   '';
  # };

  programs.home-manager.enable = true;
  home.stateVersion = "25.05";
}
