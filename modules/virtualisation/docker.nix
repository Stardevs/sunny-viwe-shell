# Container runtimes: Docker and Podman
# Enables Docker with auto-pruning and Podman with DNS support
{ pkgs, ... }:
{
  virtualisation = {
    docker = {
      enable = true;
      autoPrune = {
        enable = true;
        dates = "weekly";
      };
    };

    podman = {
      enable = true;
      dockerCompat = false;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  users.extraGroups.docker.members = [ "ninja" ];

  environment.systemPackages = with pkgs; [
    docker-compose
    dive
    lazydocker
  ];
}
