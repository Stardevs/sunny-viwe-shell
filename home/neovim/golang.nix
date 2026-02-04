# Go development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    gopls

    # Formatter
    gofumpt

    # Linter
    golangci-lint
  ];
}
