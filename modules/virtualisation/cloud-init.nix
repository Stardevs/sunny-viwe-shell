# Cloud-init for cloud VM provisioning (AWS, GCP, Azure)
# Enables automatic VM configuration from cloud metadata services
{ config, pkgs, lib, ... }:
{
  services.cloud-init = {
    enable = true;
    network.enable = true;
  };

  # Cloud VMs typically use GRUB, not systemd-boot
  # Override boot.loader in the host config if needed

  # Useful cloud tools
  environment.systemPackages = with pkgs; [
    cloud-utils
  ];
}
