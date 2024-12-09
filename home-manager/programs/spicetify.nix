{
  lib,
  isGui,
  spicetify-nix,
  pkgs,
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
    # colorScheme = "custom";
    # customColorScheme = {
    #     main_fg = "\${xrdb:color3}";
    #     secondary_fg = "\${xrdb:color6}";
    #     main_bg = "\${xrdb:color0}";
    # };
  };
}
