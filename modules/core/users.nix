# User configuration
# Defines the ninja user with wheel group access and passwordless sudo for nixos-rebuild

{ config, pkgs, lib, ... }:
{
  users.users.ninja = {
    isNormalUser = true;
    description = "ninja";
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      # Add your SSH public key here
    ];
  };

  # Allow passwordless sudo for nixos-rebuild
  security.sudo.extraRules = [
    {
      groups = [ "wheel" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/nixos-rebuild";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}
