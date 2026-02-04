# Shell configuration (bash, starship, fzf, zoxide, etc.)
{ config, pkgs, ... }:
{
  programs = {
    bash = {
      enable = true;
      historySize = 10000;
      historyFileSize = 10000;
      historyControl = [
        "ignoredups"
        "ignorespace"
      ];
      shellOptions = [
        "histappend"
        "checkwinsize"
        "extglob"
        "globstar"
        "autocd"
        "cdspell"
      ];
      shellAliases = {
        # Navigation
        ".." = "cd ..";
        "..." = "cd ../..";
        "..2" = "cd ../..";
        "..3" = "cd ../../..";

        # Modern replacements (eza/bat)
        ls = "eza";
        ll = "eza -la --git";
        la = "eza -a";
        lt = "eza --tree --level=2";
        cat = "bat --paging=never";

        # Git shortcuts
        gs = "git status";
        ga = "git add";
        gc = "git commit";
        gp = "git push";
        gl = "git log --oneline -20";
        gd = "git diff";

        # NixOS management
        nix-clean = "sudo nix-collect-garbage -d && nix-collect-garbage -d";
        nix-search = "nix search nixpkgs";

        # Clipboard
        pbcopy = "xclip -selection clipboard";
        pbpaste = "xclip -selection clipboard -o";
      };
    };

    starship = {
      enable = true;
      settings = {
        add_newline = false;
        format = "$directory$git_branch$git_status$nix_shell$cmd_duration$line_break$character";
        directory = {
          truncation_length = 3;
          truncate_to_repo = true;
        };
        git_branch = {
          format = "[$branch]($style) ";
          style = "bold purple";
        };
        git_status = {
          format = "[$all_status$ahead_behind]($style) ";
          style = "bold red";
        };
        nix_shell = {
          format = "[$symbol$state]($style) ";
          symbol = "nix ";
          style = "bold blue";
        };
        cmd_duration = {
          min_time = 2000;
          format = "[$duration]($style) ";
          style = "bold yellow";
        };
        character = {
          success_symbol = "[>](bold green)";
          error_symbol = "[>](bold red)";
        };
      };
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    fzf = {
      enable = true;
      enableBashIntegration = true;
      defaultCommand = "fd --type f --hidden --follow --exclude .git";
      fileWidgetCommand = "fd --type f --hidden --follow --exclude .git";
      fileWidgetOptions = [ "--preview 'bat --color=always --style=numbers --line-range=:500 {}'" ];
      changeDirWidgetCommand = "fd --type d --hidden --follow --exclude .git";
      changeDirWidgetOptions = [ "--preview 'eza --tree --level=1 --color=always {}'" ];
    };

    zoxide = {
      enable = true;
      enableBashIntegration = true;
    };

    eza = {
      enable = true;
      icons = "auto";
      git = true;
      extraOptions = [ "--group-directories-first" ];
    };

    bat = {
      enable = true;
      config = {
        style = "numbers,changes,header";
        pager = "less -FR";
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
        line-numbers = true;
      };
    };
  };
}
