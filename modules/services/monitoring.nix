# System monitoring tools and services
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    htop
    btop
    iotop
    sysstat
  ];

  # Prometheus node exporter for remote monitoring
  # services.prometheus.exporters.node = {
  #   enable = true;
  #   port = 9100;
  #   enabledCollectors = [ "systemd" "processes" ];
  # };
  # networking.firewall.allowedTCPPorts = [ 9100 ];
}
