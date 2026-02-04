# vm-apple: Apple Virtualization.framework VM (aarch64-linux)
{ config, pkgs, pkgs-stable, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
    ../../modules/security
    ../../modules/networking
    ../../modules/virtualisation/apple-guest.nix
    ../../modules/development/base.nix
    ../../modules/services/monitoring.nix
    ../../modules/secrets.nix
    # Uncomment to enable:
    # ../../modules/development/languages.nix
    # ../../modules/development/editors.nix
    # ../../modules/virtualisation/docker.nix
    # ../../modules/services/tailscale.nix
  ];

  networking.hostName = "vm-apple";

  # Home Manager — minimal (headless)
  home-manager.users.ninja = import ../../home/ninja-minimal.nix;

  # NixOS version — DO NOT CHANGE after initial install
  system.stateVersion = "25.05";
}
