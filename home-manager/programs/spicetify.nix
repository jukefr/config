{
  lib,
  isGui,
  spicetify-nix,
  pkgs,
  config-colors-parsed,
  ...
}:

lib.mkIf isGui {
  programs.spicetify = {
    enable = true;
    enabledExtensions = with spicetify-nix.legacyPackages.${pkgs.system}.extensions; [
      adblock
      hidePodcasts
      shuffle
    ];
    # theme = spicetify-nix.legacyPackages.${pkgs.system}.themes.text;
    colorScheme = "custom";
    customColorScheme = {
        main_fg = config-colors-parsed.colors.color3;
        secondary_fg = config-colors-parsed.colors.color6;
        main_bg = config-colors-parsed.colors.color0;
    };
  };
}
