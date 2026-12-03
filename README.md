# config

Personal NixOS, Home Manager, and `nix-on-droid` flake configuration (Hyprland, HyprPanel, Musnix, TidalCycles, Helix, and custom color schemes).

![NixOS](https://img.shields.io/badge/NixOS-Flake-5277C3?style=flat-square&logo=nixos&logoColor=white)
![Linux](https://img.shields.io/badge/Home%20Manager-2D333B?style=flat-square)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square)](https://github.com/jukefr/config/blob/main/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

## Repository layout

- `flake.nix` flake inputs (NixOS 25.05 + unstable, Home Manager, `nix-on-droid`) and outputs
- `nixos/hosts/` machine configs (`nixos-home`, `nixos-oracle`, `nixos-thinkpad`, `nixos-vm`)
- `home-manager/` user packages, shell, and desktop configs
- `nix-on-droid/` Android Nix environment config

## Usage

```bash
git clone https://github.com/jukefr/config.git
cd config
```

### NixOS + Home Manager

```bash
sudo nixos-rebuild switch --flake .
home-manager switch --flake .
```

Pass an explicit host or user when switching from a different hostname:

```bash
sudo nixos-rebuild switch --flake .#<hostname>
home-manager switch --flake .#<user>@<hostname>
```

### Adding a host

1. Add the system entry in `flake.nix`.
2. Create `nixos/hosts/<hostname>/` with `hardware-configuration.nix` and `configuration.nix`.
3. Rebuild with `sudo nixos-rebuild switch --flake .#<hostname>`.

## License

GPL-3.0-or-later. See [LICENSE](./LICENSE).
