# Core modules aggregation
# Imports all fundamental system configuration modules

{ ... }:
{
  imports = [
    ./nix.nix
    ./locale.nix
    ./users.nix
    ./boot.nix
  ];
}
