# DNS lookup and analysis tools
# Purpose: DNS diagnostics and troubleshooting
# Includes: dig, doggo, drill, dnstracer, whois
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    dig
    doggo
    drill
    dnstracer
    whois
  ];
}
