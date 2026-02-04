# Boot configuration
# Configures systemd-boot with EFI support and VM-friendly kernel parameters

{ config, pkgs, lib, ... }:
{
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
    timeout = 3;
  };

  # VM-friendly kernel parameters
  boot.kernel.sysctl = {
    "vm.swappiness" = 10;
  };
}
