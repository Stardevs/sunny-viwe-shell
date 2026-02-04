# Security baseline: sudo, polkit, firewall, kernel hardening
{ config, pkgs, lib, ... }:
{
  security = {
    sudo = {
      enable = true;
      wheelNeedsPassword = true;
    };
    polkit.enable = true;
  };

  # Kernel hardening
  boot.kernel.sysctl = {
    "kernel.kptr_restrict" = 2;
    "kernel.dmesg_restrict" = 1;
    "kernel.sysrq" = 176;
    "fs.suid_dumpable" = 0;
  };

  # Firewall
  networking.firewall = {
    enable = true;
    allowPing = true;
  };
}
