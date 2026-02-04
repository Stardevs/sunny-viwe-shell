# Fail2ban brute-force protection
{ config, pkgs, lib, ... }:
{
  services.fail2ban = {
    enable = true;
    maxretry = 5;
    bantime = "10m";
    bantime-increment = {
      enable = true;
      maxtime = "48h";
    };
    jails = {
      sshd = {
        settings = {
          enabled = true;
          filter = "sshd";
          maxretry = 3;
        };
      };
    };
  };
}
