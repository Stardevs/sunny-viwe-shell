# Python development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    pyright

    # Formatter and Linter
    ruff
    black
  ];
}
