# Tailscale mesh VPN
{ config, pkgs, lib, ... }:
{
  services.tailscale.enable = true;

  networking.firewall = {
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };

  environment.systemPackages = [ pkgs.tailscale ];
}
