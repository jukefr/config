{
  lib,
  isGui,
  inputs,
  pkgs,
  config-colors,
  ...
}:

lib.mkIf isGui {
  programs.spicetify = {
    enable = true;
    enabledExtensions = with inputs.spicetify-nix.legacyPackages.${pkgs.system}.extensions; [
      adblock
      hidePodcasts
      shuffle
    ];
    theme.name = inputs.spicetify-nix.legacyPackages.${pkgs.system}.themes.text.name;
    theme.src = inputs.spicetify-nix.legacyPackages.${pkgs.system}.themes.text.src;
    theme.patches = inputs.spicetify-nix.legacyPackages.${pkgs.system}.themes.text.patches;
    theme.injectCss = true;
    theme.additionalCss = ''
      * {
        font-family: "ComicShannsMono Nerd Font" !important;
      }
      :root {
        --font-family: "ComicShannsMono Nerd Font";
        --font-family-header: "ComicShannsMono Nerd Font";
      }
    '';
    colorScheme = "custom";
    customColorScheme = {
      accent = lib.removePrefix "#" config-colors.parsed.colors.color4;
      accent-active = lib.removePrefix "#" config-colors.parsed.colors.color6;
      accent-inactive = lib.removePrefix "#" config-colors.parsed.colors.color0;
      banner = lib.removePrefix "#" config-colors.parsed.colors.color6;
      border-active = lib.removePrefix "#" config-colors.parsed.colors.color6;
      border-inactive = lib.removePrefix "#" config-colors.parsed.colors.color8;
      header = lib.removePrefix "#" config-colors.parsed.colors.color8;
      highlight = lib.removePrefix "#" config-colors.parsed.colors.color0;
      main = lib.removePrefix "#" config-colors.parsed.colors.color0;
      notification = lib.removePrefix "#" config-colors.parsed.colors.color4;
      notification-error = lib.removePrefix "#" config-colors.parsed.colors.color1;
      subtext = lib.removePrefix "#" config-colors.parsed.colors.color7;
      text = lib.removePrefix "#" config-colors.parsed.colors.color15;
    };
  };
}
