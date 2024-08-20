{
  pkgs,
  lib,
  config,
  ...
}:
{
  # SunShine
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };
}
