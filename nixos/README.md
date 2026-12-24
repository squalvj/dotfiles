# How to use this

1. Copy these files into /etc/nixos/.
2. Update /etc/nixos/configuration.nix to include the `development.nix`
3. Ran `sudo nixos-rebuild switch --flake /etc/nixos#nixos`
4. Restart `sudo reboot`
