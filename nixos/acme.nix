{
  config,
  lib,
  pkgs,
  ...
}:
{
  security.acme = {
    defaults.email = "acme@juke.fr";
    acceptTerms = true;
  };
}
