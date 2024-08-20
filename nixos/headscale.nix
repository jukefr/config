{
  pkgs,
  lib,
  config,
  ...
}:
let
  domain = "juke.fr";
in
{
  services = {
    headscale = {
      enable = true;
      address = "0.0.0.0";
      port = 8080;
      settings = {
        server_url = "https://headscale.${domain}";
        dns_config = {
          base_domain = domain;
          magic_dns = true;
          domains = [ "headscale.${domain}" ];
          nameserver = [
            "1.1.1.1"
            "9.9.9.9"
          ];
        };
        logtail.enabled = false;
      };
    };

    nginx.virtualHosts.headscale.${domain} = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "http://localhost:${toString config.services.headscale.port}";
        proxyWebsockets = true;
      };
    };
  };

  environment.systemPackages = [ config.services.headscale.package ];
}
