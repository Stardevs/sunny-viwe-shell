# Security module group
{ ... }:
{
  imports = [
    ./base.nix
    ./ssh.nix
    ./fail2ban.nix
    ./audit.nix
  ];
}
