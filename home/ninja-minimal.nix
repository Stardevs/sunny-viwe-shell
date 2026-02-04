# Minimal Home Manager configuration (headless VMs)
{ config, pkgs, ... }:
{
  imports = [
    ./shell.nix
  ];

  home = {
    username = "ninja";
    homeDirectory = "/home/ninja";
    stateVersion = "24.11";

    packages = with pkgs; [
      ripgrep
      fd
      htop
      btop
      tree
      unzip
      jq
    ];

    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
      PAGER = "bat --paging=always";
      MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    };
  };

  programs = {
    home-manager.enable = true;

    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        pull.rebase = true;
      };
    };
  };
}
