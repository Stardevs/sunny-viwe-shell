# KDE Plasma 6 desktop environment with SDDM
{ config, pkgs, lib, ... }:
{
  services = {
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
    };

    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    printing.enable = true;
  };

  # Desktop VMs use NetworkManager instead of systemd-networkd
  networking.networkmanager.enable = true;
  # Disable systemd-networkd when using NetworkManager
  networking.useNetworkd = lib.mkForce false;
  systemd.network.enable = lib.mkForce false;

  environment.systemPackages = with pkgs; [
    networkmanagerapplet
  ];

  users.users.ninja.extraGroups = [ "networkmanager" ];
}
