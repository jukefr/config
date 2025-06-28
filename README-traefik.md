# Traefik Reverse Proxy Setup (Native NixOS)

This configuration sets up Traefik as a native NixOS service, providing a clean and integrated reverse proxy solution for your Oracle VPS.

## What's Changed

1. **Removed nginx** from the Headscale configuration
2. **Added native Traefik service** using NixOS's built-in support
3. **Headscale** continues to run as a native service on localhost
4. **Automatic SSL certificates** via Let's Encrypt
5. **Docker provider** for easy application discovery

## Files Modified

- `nixos/custom/headscale.nix` - Removed nginx configuration
- `nixos/custom/traefik.nix` - Native Traefik service configuration
- `setup-traefik.sh` - Simple setup script for Docker network

## Benefits of Native NixOS Traefik

- **Declarative configuration** - Everything managed by NixOS
- **Automatic service management** - Starts/restarts with system
- **Better integration** - Uses NixOS user management and security
- **Simpler setup** - No Docker Compose complexity
- **Easier updates** - Managed through NixOS updates

## Configuration Details

### Static Configuration
- HTTP to HTTPS redirects
- Docker provider for automatic service discovery
- Let's Encrypt certificate resolver
- JSON logging and metrics

### Dynamic Configuration
- Headscale router pointing to localhost:8085
- Traefik dashboard at `traefik.juke.fr`
- Proper headers for Headscale

## Setup Instructions

1. **Deploy the NixOS configuration:**
   ```bash
   sudo nixos-rebuild switch
   ```

2. **Create the Docker network:**
   ```bash
   chmod +x setup-traefik.sh
   ./setup-traefik.sh
   ```

3. **Verify Traefik is running:**
   ```bash
   sudo systemctl status traefik
   ```

## Adding Other Applications

### Option 1: Docker Containers (Recommended)
Run your applications in Docker with the `traefik` network and appropriate labels:

```bash
docker run -d \
  --name myapp \
  --network traefik \
  -l "traefik.enable=true" \
  -l "traefik.http.routers.myapp.rule=Host(\`myapp.juke.fr\`)" \
  -l "traefik.http.routers.myapp.entrypoints=websecure" \
  -l "traefik.http.routers.myapp.tls.certresolver=letsencrypt" \
  -l "traefik.http.services.myapp.loadbalancer.server.port=8080" \
  myapp:latest
```

### Option 2: Native Services
Add to the `dynamicConfigOptions` in `traefik.nix`:

```nix
http.routers.myapp = {
  rule = "Host(`myapp.juke.fr`)";
  service = "myapp";
  tls.certResolver = "letsencrypt";
};

http.services.myapp = {
  loadBalancer.servers = [
    { url = "http://127.0.0.1:8080"; }
  ];
};
```

## URLs

- Headscale: `https://headscale.juke.fr`
- Traefik Dashboard: `https://traefik.juke.fr`

## Monitoring

- **Service status**: `sudo systemctl status traefik`
- **Logs**: `sudo journalctl -u traefik -f`
- **Access logs**: `tail -f /var/log/traefik/access.log`
- **Dashboard**: Visit `https://traefik.juke.fr`

## Troubleshooting

- **Check Traefik logs**: `sudo journalctl -u traefik -f`
- **Verify Docker network**: `docker network ls | grep traefik`
- **Check certificates**: `ls -la /var/lib/traefik/`
- **Test connectivity**: `curl -I https://headscale.juke.fr`

## Security Features

- Runs as dedicated `traefik` user
- Minimal capabilities (only `cap_net_bind_service`)
- Private directories and devices
- No new privileges
- File descriptor limits 