# Services module group
{ ... }:
{
  imports = [
    ./tailscale.nix
    ./monitoring.nix
  ];
}
