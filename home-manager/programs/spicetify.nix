{ lib, isGui, ... }:

lib.mkIf isGui {
  programs.spicetify = {
    enable = true;
    enabledExtensions = with spicetify.legacyPackages.${pkgs.system}.extensions; [
      adblock
      hidePodcasts
      shiffle
      fullAppDisplay
    ];
  };
}
