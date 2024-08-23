{
  config,
  pkgs,
  lib,
  ...
}:
let
  username = import ../username.nix;
  hostname = import ../hostname.nix;
in
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = username;
  # Handle GrapheneOS Nix-On-Droid case TODO: find a better solution
  home.homeDirectory =
    if hostname != "localhost" then "/home/${username}" else "/data/data/com.termux.nix/files/home";


  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.05"; # Please read the comment before changing.

  # ALLOW UNFREE
  nixpkgs.config.allowUnfree = true;

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages =
    [
      # # Adds the 'hello' command to your environment. It prints a friendly
      # # "Hello, world!" when run.
      # pkgs.hello

      # # It is sometimes useful to fine-tune packages, for example, by applying
      # # overrides. You can do that directly here, just don't forget the
      # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
      # # fonts?
      # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

      # # You can also create simple shell scripts directly inside your
      # # configuration. For example, this adds a command 'my-hello' to your
      # # environment:
      # (pkgs.writeShellScriptBin "my-hello" ''
      #   echo "Hello, ${config.home.username}!"
      # '')

      # TOOLS
      pkgs.hexyl
      pkgs.tldr
      pkgs.ncdu
      pkgs.pfetch-rs
      pkgs.radare2
      pkgs.boinc
      pkgs.tmux
      pkgs.trash-cli
      pkgs.perl
      pkgs.openssh
      pkgs.diffutils
      pkgs.patch
      pkgs.findutils
      pkgs.diffstat
      pkgs.gnugrep
      pkgs.gnused
      pkgs.gawk
      pkgs.coreutils
      pkgs.ncurses
      pkgs.xclip
      
      # C/C++ DEV
      pkgs.clang-tools
      pkgs.lldb
      pkgs.lld
      # pkgs.gcc # EVIL
      pkgs.valgrind
      pkgs.norminette
      pkgs.clang

      # PYTHON DEV
      pkgs.python3
      pkgs.python311Packages.python-lsp-server

      # JS DEV
      pkgs.nodejs_20 # LTS
      pkgs.nodePackages.typescript-language-server

      # BASH DEV
      pkgs.nodePackages.bash-language-server

      # HTML/CSS/JSON DEV
      pkgs.vscode-langservers-extracted

      # DOCKER DEV
      pkgs.docker-compose-language-service
      pkgs.dockerfile-language-server-nodejs

      # MARKDOWN DEV
      pkgs.markdown-oxide

      # NIX DEV
      pkgs.nil

      # RUST DEV
      pkgs.rustc
      pkgs.cargo
      pkgs.rust-analyzer
      pkgs.rustfmt
      pkgs.clippy

      # JAVA DEV
      pkgs.jdt-language-server

      # YAML DEV
      pkgs.yaml-language-server

      # TOML
      pkgs.taplo
    ]
    ++ lib.optionals (hostname == "nixos-home" || hostname == "nixos-thinkpad") [
      # TOOLS
      pkgs.nvtopPackages.full

      # GAMES
      # pkgs.lutris
      # pkgs.steam
      pkgs.mangohud
      pkgs.gamemode
      pkgs.prismlauncher
      pkgs.moonlight-qt

      # GUI APPS
      # pkgs.gnome.gnome-tweaks
      # pkgs.gnome.gnome-terminal
      pkgs.ghidra
      pkgs.firefox
      pkgs.discord
      pkgs.protonvpn-gui
      pkgs.orca-slicer
      pkgs.bambu-studio
      pkgs.spotify
      pkgs.kdePackages.krdc

      # GNOME EXTENSIONS
      # pkgs.gnomeExtensions.pop-shell
      # pkgs.gnomeExtensions.dash-to-panel
      # pkgs.gnomeExtensions.appindicator
    ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/kate/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "hx";
    BROWSER = "firefox";
    XDG_DATA_DIRS = "$HOME/.nix-profile/share:$XDG_DATA_DIRS";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # IMPORTS
  imports = [ ./programs ];

  # UGLY FIX FOR DESKTOP ICONS
  # targets.genericLinux.enable = true;
  # home.activation = {
  #   linkDesktopApplications = {
  #     after = [
  #       "writeBoundary"
  #       "createXdgUserDirectories"
  #     ];
  #     before = [ ];
  #     data = "/run/wrappers/bin/sudo /run/current-system/sw/bin/chmod -R 777 $HOME/.nix-profile/share/applications && update-desktop-database $HOME/.nix-profile/share/applications";
  #   };
  # };
}
