{ config, ... }:
let
  domain = "juke.fr";
  derpPort = 3478;
  baseDomain = "hs.juke.fr";
in
{
  boot.kernel.sysctl = {
    "net.ipv4.conf.all.forwarding" = true;
    "net.ipv6.conf.all.forwarding" = true;
  };
  services = {
    headscale = {
      enable = true;
      address = "127.0.0.1";
      port = 8085;
      settings = {
        dns = {
          base_domain = baseDomain;
          search_domains = [ baseDomain ];
          nameservers = {
            global = [
              "1.1.1.1"
              "9.9.9.9"
            ];
          };
          override_local_dns = true;
          magic_dns = true;
        };
        server_url = "https://headscale.${domain}";
        metrics_listen_addr = "127.0.0.1:8095";
        logtail = {
          enabled = false;
        };
        log = {
          level = "warn";
        };
        # ip_prefixes = [
        #   "100.64.0.0/10"
        #   "fdef:6567:bd7a::/48"
        # ];
        derp.server = {
          enable = true;
          region_id = 999;
          stun_listen_addr = "0.0.0.0:${toString derpPort}";
        };
      };
    };

    nginx = {
      enable = true;
      virtualHosts."headscale.${domain}" = {
        forceSSL = true;
        enableACME = true;
        locations = {
          "/" = {
            proxyPass = "http://localhost:${toString config.services.headscale.port}";
            proxyWebsockets = true;
          };
          "/metrics" = {
            proxyPass = "http://${config.services.headscale.settings.metrics_listen_addr}/metrics";
          };
        };
      };
    };
  };

  networking.firewall.allowedUDPPorts = [ derpPort ];
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  environment.systemPackages = [ config.services.headscale.package ];
}
