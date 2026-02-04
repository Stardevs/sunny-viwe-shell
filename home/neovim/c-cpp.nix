# C/C++ development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    clang-tools # includes clangd and clang-format
  ];
}
