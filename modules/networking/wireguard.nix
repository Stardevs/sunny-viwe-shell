# WireGuard VPN tools and firewall rules
# Purpose: VPN connectivity and configuration
# Features: wireguard-tools, firewall rules for UDP 51820
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    wireguard-tools
  ];

  networking.firewall = {
    allowedUDPPorts = [ 51820 ];
    checkReversePath = "loose";
  };

  # Example WireGuard interface (commented out - configure per host)
  # networking.wg-quick.interfaces = {
  #   wg0 = {
  #     address = [ "10.0.0.2/24" ];
  #     dns = [ "1.1.1.1" ];
  #     privateKeyFile = config.age.secrets.wireguard-private.path;
  #     peers = [
  #       {
  #         publicKey = "SERVER_PUBLIC_KEY";
  #         allowedIPs = [ "0.0.0.0/0" "::/0" ];
  #         endpoint = "vpn.example.com:51820";
  #         persistentKeepalive = 25;
  #       }
  #     ];
  #   };
  # };
}
