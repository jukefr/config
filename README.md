# config
my nixos and home-manager config

![NixOS](https://img.shields.io/badge/NixOS-Flake-5277C3?style=flat-square&logo=nixos&logoColor=white)
![Linux](https://img.shields.io/badge/Home%20Manager-2D333B?style=flat-square)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square)](https://github.com/jukefr/config/blob/main/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

## 1. Clone and enter directory
```shell
git clone https://codeberg.org/juke/config
cd config
```

## 2.a. NixOS + Home-Manager (flake)
```shell
# Build and switch NixOS configuration
sudo nixos-rebuild switch --flake .

# Build and switch Home-Manager configuration
home-manager switch --flake .
```

## 2.b. Home-Manager only (flake)
```shell
# Build and switch Home-Manager configuration
home-manager switch --flake .
```

## 3. Passing a custom user and hostname
```shell
# Build and switch NixOS configuration
sudo nixos-rebuild switch --flake .#hostname

# Build and switch Home-Manager configuration
home-manager switch --flake .#user@hostname
```

## 4. Adding a new system
1. Add your system configuration to the `systems` list in flake.nix
2. Create a new directory under nixos/hosts/[hostname]
3. Add your hardware-configuration.nix and configuration.nix
4. Use the appropriate command from section 2 to build and switch

