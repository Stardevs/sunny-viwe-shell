# Networking module group
# Purpose: Import all networking-related modules
# Modules: base, dns-tools, net-tools, wireguard
{ ... }:
{
  imports = [
    ./base.nix
    ./dns-tools.nix
    ./net-tools.nix
    ./wireguard.nix
  ];
}
