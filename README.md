# config

## nix
install nix

https://nixos.org/download/

## home-manager
install home manager

https://nix-community.github.io/home-manager/index.xhtml#ch-installation

## link
link home manager config

```bash
ln -s $PWD/home.nix /home/$USER/.config/home-manager/
```

## create username file

```bash
touch username.nix
```

fill it up

```nix
"user"
```

## switch
```bash
home-manager switch
```

## cool site
https://home-manager-options.extranix.com/
