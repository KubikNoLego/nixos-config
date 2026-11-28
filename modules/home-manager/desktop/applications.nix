{ pkgs, ... }: {

  programs.ghostty = {
    enable = true;

    settings = {
      theme = "noctalia";
      font-size = 12;
      font-family = "JetBrainsMono Nerd Font";

      window-padding-x = 14;
      window-padding-y = 12;

      shell-integration = "fish";
      mouse-hide-while-typing = true;

      background-opacity = 0.7;
      background-opacity-cells = true;
    };
  };

  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        position = "auto";
      };

      display = {
        separator = ": ";
      };

      modules = [
        "title"
        "separator"
        "os"
        "uptime"
        "wm"
        "memory"
        "swap"
      ];
    };
  };

  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
  };

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "inode/directory" = "org.kde.dolphin.desktop";
      "application/x-gnome-saved-search" = "org.kde.dolphin.desktop";
    };
  };
}