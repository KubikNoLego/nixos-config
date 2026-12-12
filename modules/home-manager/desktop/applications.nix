{pkgs, ...}: {
  programs.kitty = {
    enable = true;

    settings = {
      font_family = "JetBrainsMono Nerd Font";
      font_size = 12;
      disable_ligatures = "never";

      confirm_os_window_close = 0;

      cursor_shape = "beam";
      cursor_trail = 1;
      shell = "${pkgs.fish}/bin/fish";

      url_style = "curly";
      window_padding_width = 14;
      background_opacity = "0.7";

      mouse_hide_wait = 3;
    };

    extraConfig = ''
      include themes/noctalia.conf
    '';
  };
  programs.ghostty = {
    enable = false;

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
        position = "left";
      };

      display = {
        separator = " 󰁔 ";
      };

      modules = [
        "title"
        "separator"

        {
          type = "os";
          key = "󰣇 OS";
        }
        {
          type = "host";
          key = "󰌢 Host";
        }
        {
          type = "kernel";
          key = "󰒋 Kernel";
        }
        {
          type = "uptime";
          key = "󰅐 Uptime";
        }

        "break"

        {
          type = "shell";
          key = "󰆍 Shell";
        }
        {
          type = "terminal";
          key = "󰞷 Terminal";
        }
        {
          type = "wm";
          key = "󰖲 WM";
        }
        {
          type = "packages";
          key = "󰏖 Packages";
          format = "{flatpak-all} Flatpak, {nix-all} Nix";
        }

        "break"

        {
          type = "cpu";
          key = "󰻠 CPU";
          format = "{name}";
        }
        {
          type = "gpu";
          key = "󰢮 GPU";
          format = "{name}";
        }
        {
          type = "memory";
          key = "󰍛 Memory";
        }
        {
          type = "swap";
          key = "󰓡 Swap";
        }
        {
          type = "disk";
          key = "󰋊 Disk";
          format = "{size-used} / {size-total} ({size-percentage})";
        }

        "break"

        {
          type = "battery";
          key = "󰁹 Battery";
        }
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
      # File manager
      "inode/directory" = ["dev.noctalia.luciole.desktop"];
      "application/x-gnome-saved-search" = ["dev.noctalia.luciole.desktop"];

      # Browser
      "text/html" = ["app.zen_browser.zen.desktop"];
      "application/xhtml+xml" = ["app.zen_browser.zen.desktop"];
      "x-scheme-handler/http" = ["app.zen_browser.zen.desktop"];
      "x-scheme-handler/https" = ["app.zen_browser.zen.desktop"];

      # PDF and EPUB
      "application/pdf" = ["org.kde.okular.desktop"];
      "application/epub+zip" = ["org.kde.okular.desktop"];

      # Images
      "image/png" = ["org.kde.gwenview.desktop"];
      "image/jpeg" = ["org.kde.gwenview.desktop"];
      "image/webp" = ["org.kde.gwenview.desktop"];
      "image/gif" = ["org.kde.gwenview.desktop"];
      "image/bmp" = ["org.kde.gwenview.desktop"];
      "image/tiff" = ["org.kde.gwenview.desktop"];
      "image/avif" = ["org.kde.gwenview.desktop"];
      "image/svg+xml" = ["org.kde.gwenview.desktop"];

      # Video
      "video/mp4" = ["org.kde.haruna.desktop"];
      "video/x-matroska" = ["org.kde.haruna.desktop"];
      "video/webm" = ["org.kde.haruna.desktop"];
      "video/x-msvideo" = ["org.kde.haruna.desktop"];
      "video/mpeg" = ["org.kde.haruna.desktop"];

      # Audio
      "audio/mpeg" = ["org.kde.haruna.desktop"];
      "audio/flac" = ["org.kde.haruna.desktop"];
      "audio/ogg" = ["org.kde.haruna.desktop"];
      "audio/wav" = ["org.kde.haruna.desktop"];
      "audio/x-wav" = ["org.kde.haruna.desktop"];
      "audio/aac" = ["org.kde.haruna.desktop"];
      "audio/opus" = ["org.kde.haruna.desktop"];

      # Text and source code
      "text/plain" = ["nvim.desktop"];
      "text/markdown" = ["nvim.desktop"];
      "text/x-python" = ["nvim.desktop"];
      "text/x-c" = ["nvim.desktop"];
      "text/x-c++" = ["nvim.desktop"];
      "text/x-java" = ["nvim.desktop"];
      "text/x-shellscript" = ["nvim.desktop"];
      "application/json" = ["nvim.desktop"];
      "application/toml" = ["nvim.desktop"];
      "application/x-yaml" = ["nvim.desktop"];
      "application/x-nix" = ["nvim.desktop"];
      "application/javascript" = ["nvim.desktop"];
      "application/typescript" = ["nvim.desktop"];

      # Office documents
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = ["org.onlyoffice.desktopeditors.desktop"];
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = ["org.onlyoffice.desktopeditors.desktop"];
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" = ["org.onlyoffice.desktopeditors.desktop"];

      "application/msword" = ["org.onlyoffice.desktopeditors.desktop"];
      "application/vnd.ms-excel" = ["org.onlyoffice.desktopeditors.desktop"];
      "application/vnd.ms-powerpoint" = ["org.onlyoffice.desktopeditors.desktop"];

      # Archives
      "application/zip" = ["dev.noctalia.luciole.desktop"];
      "application/x-tar" = ["dev.noctalia.luciole.desktop"];
      "application/gzip" = ["dev.noctalia.luciole.desktop"];
      "application/x-7z-compressed" = ["dev.noctalia.luciole.desktop"];
      "application/x-rar" = ["dev.noctalia.luciole.desktop"];
      "application/x-bzip2" = ["dev.noctalia.luciole.desktop"];
      "application/x-xz" = ["dev.noctalia.luciole.desktop"];
    };
  };
}
