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
    theme = spicetify-nix.legacyPackages.${pkgs.system}.themes.text;
    colorScheme = "custom";
    customColorScheme = {
      accent = lib.removePrefix "#" config-colors-parsed.colors.color4;
      accent-active = lib.removePrefix "#" config-colors-parsed.colors.color6;
      accent-inactive = lib.removePrefix "#" config-colors-parsed.colors.color0;
      banner = lib.removePrefix "#" config-colors-parsed.colors.color6;
      border-active = lib.removePrefix "#" config-colors-parsed.colors.color6;
      border-inactive = lib.removePrefix "#" config-colors-parsed.colors.color8;
      header = lib.removePrefix "#" config-colors-parsed.colors.color8;
      highlight = lib.removePrefix "#" config-colors-parsed.colors.color0;
      main = lib.removePrefix "#" config-colors-parsed.colors.color0;
      notification = lib.removePrefix "#" config-colors-parsed.colors.color4;
      notification-error = lib.removePrefix "#" config-colors-parsed.colors.color1;
      subtext = lib.removePrefix "#" config-colors-parsed.colors.color7;
      text = lib.removePrefix "#" config-colors-parsed.colors.color15;
    };
  };
}
