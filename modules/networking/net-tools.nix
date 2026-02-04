# Network scanning, monitoring, and diagnostic tools
# Purpose: Network performance analysis and troubleshooting
# Includes: nmap, tcpdump, mtr, iftop, nethogs, bandwhich
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    nmap
    tcpdump
    mtr
    iftop
    nethogs
    bandwhich
    traceroute
    netcat-gnu
    arp-scan
    speedtest-cli
    curlie
    iproute2
    iputils
    ethtool
  ];
}
