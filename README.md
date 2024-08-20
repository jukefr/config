# config
my nixos and home-manager config

## 1. common
```shell
touch username.nix # fill it up
touch hostname.nix # fill it up
```

## 2.a. nixos + home-manager combo
```shell
sudo ln -s $PWD/nixos/custom.nix /etc/nixos/
sudo nano /etc/nixos/configuration.nix # add import of custom.nix
sudo nixos-rebuild switch
```

## 2.b. home-manager only
```shell
ln -s $PWD/home-manager/home.nix ~/.config/home-manager/
home-manager switch
```
