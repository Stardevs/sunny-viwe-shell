# vm-desktop: KVM/QEMU virtual machine with KDE Plasma desktop
{ config, pkgs, pkgs-stable, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
    ../../modules/security
    ../../modules/networking
    ../../modules/desktop
    ../../modules/virtualisation/qemu-guest.nix
    ../../modules/development
    ../../modules/services/monitoring.nix
    ../../modules/secrets.nix
    # Uncomment to enable:
    # ../../modules/virtualisation/docker.nix
    # ../../modules/services/tailscale.nix
  ];

  networking.hostName = "vm-desktop";

  # Home Manager — full (desktop with neovim + plasma)
  home-manager.users.ninja = import ../../home/ninja.nix;

  # NixOS version — DO NOT CHANGE after initial install
  system.stateVersion = "25.05";
}
