{ pkgs, ... }: {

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