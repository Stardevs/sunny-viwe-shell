# System monitoring tools and services
{ pkgs, ... }:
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
