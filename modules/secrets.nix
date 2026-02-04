# Agenix secrets management
{ config, pkgs, lib, ... }:
let
  wireguardSecretPath = ../secrets/wireguard-private.age;
  wireguardSecretExists = builtins.pathExists wireguardSecretPath;
in
{
  age.secrets = lib.mkIf wireguardSecretExists {
    wireguard-private = {
      file = wireguardSecretPath;
      path = "/run/agenix/wireguard-private";
      mode = "0400";
    };
  };

  environment.systemPackages = [ pkgs.age ];
}
