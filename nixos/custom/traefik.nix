{ config, ... }:
let
  domain = "juke.fr";
in
{
  # Enable Docker for Traefik provider
  virtualisation.docker.enable = true;

  services.traefik = {
    enable = true;
    group = "docker"; # For Docker provider access
    
    staticConfigOptions = {
      global = {
        checkNewVersion = false;
        sendAnonymousUsage = false;
      };

      api = {
        dashboard = true;
        debug = false;
      };

      entryPoints = {
        web = {
          address = ":80";
          http.redirections.entrypoint = {
            to = "websecure";
            scheme = "https";
            permanent = true;
          };
        };
        websecure = {
          address = ":443";
        };
      };

      providers = {
        docker = {
          endpoint = "unix:///var/run/docker.sock";
          exposedByDefault = false;
          network = "traefik";
        };
        file = {
          filename = "/etc/traefik/dynamic/config.toml";
          watch = true;
        };
      };

      certificatesResolvers.letsencrypt.acme = {
        email = "acme@juke.fr";
        storage = "/var/lib/traefik/acme.json";
        httpChallenge.entryPoint = "web";
      };

      log = {
        level = "INFO";
        format = "json";
      };

      accessLog = {
        format = "json";
        filePath = "/var/log/traefik/access.log";
      };

      metrics.prometheus = {
        addEntryPointsLabels = true;
        addServicesLabels = true;
      };
    };

    dynamicConfigOptions = {
      http.routers = {
        headscale = {
          rule = "Host(`headscale.${domain}`)";
          service = "headscale";
          tls.certResolver = "letsencrypt";
          middlewares = [ "headscale-headers" ];
        };
        traefik-dashboard = {
          rule = "Host(`traefik.9029927.xyz`)";
          service = "api@internal";
          tls.certResolver = "letsencrypt";
        };
      };

      http.services = {
        headscale = {
          loadBalancer.servers = [
            { url = "http://127.0.0.1:8085"; }
          ];
        };
      };

      http.middlewares = {
        headscale-headers = {
          headers.customRequestHeaders = {
            X-Forwarded-Proto = "https";
            X-Forwarded-Host = "headscale.${domain}";
          };
        };
      };
    };

    dataDir = "/var/lib/traefik";
  };

  # Create log directory
  systemd.tmpfiles.rules = [
    "d /var/log/traefik 0755 traefik traefik -"
  ];

  # Allow Traefik to bind to ports 80 and 443
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  # Add traefik user to docker group for Docker provider access
  users.users.traefik.extraGroups = [ "docker" ];
} 
