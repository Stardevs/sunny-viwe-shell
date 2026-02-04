# KDE Plasma configuration via plasma-manager
{ config, pkgs, ... }:
{
  programs.plasma = {
    enable = true;
    overrideConfig = false;
    workspace = {
      clickItemTo = "select";
    };
    shortcuts = {
      kwin = {
        "Window Quick Tile Left" = "Ctrl+Left";
        "Window Quick Tile Right" = "Ctrl+Right";
        "Window Quick Tile Top" = "Ctrl+Up";
        "Window Quick Tile Bottom" = "Ctrl+Down";
        "Window Quick Tile Top Left" = "Ctrl+Shift+Left";
        "Window Quick Tile Top Right" = "Ctrl+Shift+Right";
        "Window Quick Tile Bottom Left" = "Ctrl+Shift+Down";
        "Window Quick Tile Bottom Right" = "Ctrl+Shift+Up";
        "Window Maximize" = "Ctrl+M";
        "Window Minimize" = "Ctrl+H";
        "Window Close" = "Ctrl+Q";
        "Window Fullscreen" = "Ctrl+F";
        "Switch to Desktop 1" = "Ctrl+1";
        "Switch to Desktop 2" = "Ctrl+2";
        "Switch to Desktop 3" = "Ctrl+3";
        "Switch to Desktop 4" = "Ctrl+4";
        "Window to Desktop 1" = "Ctrl+Shift+1";
        "Window to Desktop 2" = "Ctrl+Shift+2";
        "Window to Desktop 3" = "Ctrl+Shift+3";
        "Window to Desktop 4" = "Ctrl+Shift+4";
        "Switch One Desktop to the Left" = "Ctrl+Meta+Left";
        "Switch One Desktop to the Right" = "Ctrl+Meta+Right";
        "Overview" = "Ctrl+Tab";
        "ExposeAll" = "Ctrl+E";
      };
      plasmashell = {
        "activate application launcher" = "Ctrl+Space";
      };
      "org.kde.spectacle.desktop" = {
        "FullScreenScreenShot" = "Ctrl+Shift+3";
        "ActiveWindowScreenShot" = "Ctrl+Shift+4";
        "RectangularRegionScreenShot" = "Ctrl+Shift+5";
      };
      "org.kde.konsole.desktop" = {
        "_launch" = "Ctrl+Return";
      };
    };
    configFile = {
      kwinrc = {
        Desktops = {
          Number = 4;
          Rows = 1;
        };
        "org.kde.kdecoration2" = {
          ButtonsOnLeft = "XIA";
          ButtonsOnRight = "";
        };
      };
      konsolerc = {
        Shortcuts = {
          copy = "Ctrl+C";
          paste = "Ctrl+V";
        };
      };
    };
  };

  programs.konsole = {
    enable = true;
    defaultProfile = "Dark";
    profiles.Dark = {
      colorScheme = "Catppuccin-Mocha";
      font = {
        name = "Hack";
        size = 11;
      };
      extraConfig = {
        General = {
          TerminalMargin = 10;
          TerminalColumns = 120;
          TerminalRows = 36;
        };
        Scrolling = {
          HistoryMode = 2;
          ScrollBarPosition = 0;
        };
        "Cursor Options" = {
          CursorShape = 1;
        };
      };
    };
    extraConfig = {
      KonsoleWindow = {
        ShowMenuBarByDefault = false;
      };
      TabBar = {
        TabBarVisibility = "ShowTabBarWhenNeeded";
      };
    };
  };
}
