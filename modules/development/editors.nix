# System-level editor installations
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    neovim
    helix
  ];

  # Set neovim as default editor
  environment.variables.EDITOR = "nvim";
}
