# vm-cloud: Cloud virtual machine (AWS/GCP/Azure)
{ config, lib, pkgs, pkgs-stable, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/core
    ../../modules/security
    ../../modules/networking
    ../../modules/virtualisation/cloud-init.nix
    ../../modules/development/base.nix
    ../../modules/services/monitoring.nix
    ../../modules/secrets.nix
    # Uncomment to enable:
    # ../../modules/development/languages.nix
    # ../../modules/virtualisation/docker.nix
    # ../../modules/services/tailscale.nix
  ];

  networking.hostName = "vm-cloud";

  # Cloud VMs use GRUB (no EFI)
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
  };

  # Home Manager — minimal (headless)
  home-manager.users.ninja = import ../../home/ninja-minimal.nix;

  # NixOS version — DO NOT CHANGE after initial install
  system.stateVersion = "25.05";
}
