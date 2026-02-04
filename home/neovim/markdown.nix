# Markdown development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    marksman # Markdown LSP with wiki-links, references, TOC

    # Linter
    markdownlint-cli # Markdown style checker

    # Preview and conversion
    glow # Terminal markdown viewer
    pandoc # Universal document converter
  ];
}
