# Base networking: systemd-networkd + resolved
# Purpose: Headless VM networking (no NetworkManager)
# Features: DHCP, DNSSEC, timesyncd
{ config, pkgs, lib, ... }:
{
  networking.useNetworkd = true;

  systemd.network = {
    enable = true;
    networks."10-wan" = {
      matchConfig.Name = "en*";
      networkConfig = {
        DHCP = "yes";
        IPv6AcceptRA = true;
      };
      dhcpV4Config.RouteMetric = 1024;
    };
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      Domains = [ "~." ];
      FallbackDNS = [
        "1.1.1.1"
        "9.9.9.9"
        "8.8.8.8"
      ];
    };
  };

  # Timesyncd
  services.timesyncd.enable = true;
}
