# Lua development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    lua-language-server

    # Formatter
    stylua
  ];
}
