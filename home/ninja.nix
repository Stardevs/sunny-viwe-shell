# Full Home Manager configuration (desktop VMs)
{ config, pkgs, ... }:
{
  imports = [
    ./shell.nix
    ./neovim.nix
    ./plasma.nix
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
      xclip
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
