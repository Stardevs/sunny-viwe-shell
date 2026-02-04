# Shell/Bash development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    nodePackages.bash-language-server

    # Formatter
    shfmt

    # Linter
    shellcheck
  ];
}
