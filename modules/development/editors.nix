# System-level editor installations
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    neovim
    helix
  ];

  # Set neovim as default editor
  environment.variables.EDITOR = "nvim";
}
