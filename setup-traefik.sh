#!/usr/bin/env bash

# Setup script for Traefik with native NixOS support

echo "Setting up Traefik reverse proxy..."

# Create Traefik network for Docker provider
echo "Creating Traefik Docker network..."
docker network create traefik

echo "Setup complete!"
echo ""
echo "Next steps:"
echo "1. Deploy your NixOS configuration: sudo nixos-rebuild switch"
echo "2. Traefik will start automatically as a systemd service"
echo "3. Your Headscale will be available at: https://headscale.juke.fr"
echo "4. Traefik dashboard will be available at: https://traefik.juke.fr"
echo ""
echo "To add other applications, simply run them in Docker with the traefik network"
echo "and add the appropriate labels for automatic discovery." 
