# Development essentials: git, search tools, shell utilities
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    # Version control
    git
    git-lfs
    gh
    lazygit

    # Search and navigation
    ripgrep
    fd
    fzf

    # Data processing
    jq
    yq

    # Network/API
    curl
    httpie
    wget

    # Build tools
    gnumake

    # Documentation
    man-pages
    man-pages-posix
  ];

  documentation = {
    enable = true;
    dev.enable = true;
    man.enable = true;
  };

  programs.nix-ld.enable = true;
}
