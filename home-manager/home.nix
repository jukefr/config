{ pkgs, lib, ... }:
let
  username = import ../username.nix;
  hostname = import ../hostname.nix;
  custom-nixpkgs = import (builtins.fetchGit {
    url = "https://github.com/jukefr/nixpkgs";
    rev = "1c3b7302c0ffb3b7f172a794f9119b543d07e6b5";
  }) { };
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
    jetbrains.clion
    vim-full
    rustlings
    patchelf
    file
  ];
  tools = with pkgs; [
    # TOOLS
    hexyl
    radare2
    boinc
  ];
  minDevTools = with pkgs; [
    # C/C++ DEV
    clang-tools
    lldb
    lld
    valgrind
    norminette
    stdenv
    #glibc
    gnumake
    libbsd
    clang
    gdb
    vscode-extensions.ms-vscode.cpptools
    vscode-extensions.vadimcn.vscode-lldb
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
    obs-studio
    vesktop
  ];
  guiGames = with pkgs; [
    # GAMES
    # pkgs.lutris
    # pkgs.steam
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
    if hostname == "localhost" then
      "/data/data/com.termux.nix/files/home"
    # else if hostname == "nix-42" then
    # "/mnt/nfs/homes/${username}"
    else
      "/home/${username}";
  home.stateVersion = "24.11";
  programs.home-manager.enable = true;
  nixpkgs.config.allowUnfree = true;

  home.packages =
    minTools
    ++ tools
    ++ minDevTools
    ++ [
      # c-formatter-42-nixpkgs.c-formatter-42
      custom-nixpkgs.python311Packages.c-formatter-42
      custom-nixpkgs.python311Packages.header42
    ]
    ++ devTools
    ++ lib.optionals (hostname == "nixos-home" || hostname == "nixos-thinkpad") guiApps
    ++ lib.optionals (hostname == "nixos-home" || hostname == "nixos-thinkpad") guiGames;

  home.sessionVariables = {
    EDITOR = "hx";
    BROWSER = "firefox";
    PYTHONPATH = "${custom-nixpkgs.python311Packages.c-formatter-42}/lib/python3.11/site-packages:$PYTHONPATH";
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
      source = ./configs/.vimrc;
    };
  };
}
