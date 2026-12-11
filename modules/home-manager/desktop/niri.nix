{
  config,
  pkgs,
  lib,
  osConfig,
  ...
}: {
  wayland.windowManager.niri = {
    enable = true;

    # Niri уже устанавливается системно через programs.niri.enable.
    # Пакет здесь нужен для проверки сгенерированного KDL.
    package = pkgs.niri;

    # Не устанавливаем повторно systemd units и порталы из Home Manager:
    # ими управляет системная конфигурация NixOS.
    systemd.enable = false;
    portalPackage = null;
    xwaylandSatellitePackage = null;

    checkConfig = false;

    settings = {
      debug = lib.optionalAttrs (osConfig.networking.hostName == "laptop") {
        render-drm-device = "/dev/dri/by-path/pci-0000:00:02.0-render";

        _children = [
          {
            ignore-drm-device = "/dev/dri/by-path/pci-0000:01:00.0-render";
          }
        ];
      };
      # ---------------------------------------------------------------------
      # Input
      # ---------------------------------------------------------------------

      input = {
        keyboard = {
          xkb = {
            layout = "us,ru";
            options = "grp:caps_toggle,compose:ralt,ctrl:nocaps";
          };

          numlock = {};
        };

        touchpad = {
          tap = {};
          dwt = {};
          drag = true;
          drag-lock = {};
          natural-scroll = {};
          accel-speed = 0.2;
          scroll-method = "two-finger";
          disabled-on-external-mouse = {};
        };

        mouse = {};

        trackpoint.off = {};
      };

      # ---------------------------------------------------------------------
      # Gestures
      # ---------------------------------------------------------------------

      gestures.hot-corners.off = {};

      # ---------------------------------------------------------------------
      # Layout
      # ---------------------------------------------------------------------

      layout = {
        gaps = 12;

        always-center-single-column = {};

        center-focused-column = "never";

        preset-column-widths._children = [
          {proportion = 0.33333;}
          {proportion = 0.5;}
          {proportion = 0.66667;}
        ];

        default-column-width.proportion = 0.5;

        focus-ring = {
          width = 3;
          active-color = "#7fc8ff";
          inactive-color = "#505050";
        };

        border = {
          off = {};
        };

        shadow = {
          on = {};
          softness = 30;
          spread = 5;

          offset._props = {
            x = 0;
            y = 5;
          };

          color = "#0007";
        };

        struts = {};
      };

      # ---------------------------------------------------------------------
      # Startup
      # ---------------------------------------------------------------------

      spawn-at-startup = ["noctalia"];

      # ---------------------------------------------------------------------
      # General
      # ---------------------------------------------------------------------

      prefer-no-csd = {};

      screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

      # ---------------------------------------------------------------------
      # Window rules
      # ---------------------------------------------------------------------

      _children = [
        {
          window-rule = {
            _children = [
              {
                match._props = {
                  app-id = "^org\\.wezfurlong\\.wezterm$";
                };
              }
              {
                default-column-width = {};
              }
            ];
          };
        }

        {
          window-rule = {
            _children = [
              {
                match._props = {
                  app-id = "firefox$";
                  title = "^Picture-in-Picture$";
                };
              }
              {
                open-floating = true;
              }
            ];
          };
        }

        {
          window-rule = {
            geometry-corner-radius = 12;
            clip-to-geometry = true;
          };
        }

        {
          window-rule = {
            _children = [
              {
                match._props = {
                  app-id = "^com\\.mitchellh\\.ghostty$";
                };
              }
              {
                background-effect.blur = true;
              }
            ];
          };
        }
        {
          window-rule = {
            _children = [
              {
                match._props = {
                  app-id = "^com\\.mitchellh\\.kitty$";
                };
              }
              {
                background-effect.blur = true;
              }
            ];
          };
        }
      ];

      # ---------------------------------------------------------------------
      # Key bindings
      # ---------------------------------------------------------------------

      binds = {
        # Help
        "Mod+Shift+Slash".show-hotkey-overlay = {};

        # Applications
        "Mod+Return" = {
          _props.hotkey-overlay-title = "Open a Terminal: kitty";
          spawn = ["kitty"];
        };

        "Mod+Space" = {
          _props.hotkey-overlay-title = "Run an Application: launcher";
          spawn = [
            "noctalia"
            "msg"
            "panel-toggle"
            "launcher"
          ];
        };

        "Mod+Shift+Q".spawn = [
          "noctalia"
          "msg"
          "panel-toggle"
          "session"
        ];

        "Mod+Shift+Return".spawn = [
          "noctalia"
          "msg"
          "panel-toggle"
          "wallpaper"
        ];

        # Lock screen
        "Super+Alt+L" = {
          _props.hotkey-overlay-title = "Lock the Screen: swaylock";
          spawn = ["swaylock"];
        };

        "Super+Alt+S" = {
          _props.allow-when-locked = true;
          _props.hotkey-overlay-title = null;
          spawn-sh = "pkill orca || exec orca";
        };

        # Volume
        "XF86AudioRaiseVolume" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        };

        "XF86AudioLowerVolume" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
        };

        "XF86AudioMute" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };

        "XF86AudioMicMute" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        };

        # Media
        "XF86AudioPlay" = {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl play-pause";
        };

        "XF86AudioStop" = {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl stop";
        };

        "XF86AudioPrev" = {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl previous";
        };

        "XF86AudioNext" = {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl next";
        };

        # Brightness
        "XF86MonBrightnessUp" = {
          _props.allow-when-locked = true;
          spawn = [
            "brightnessctl"
            "--class=backlight"
            "set"
            "+10%"
          ];
        };

        "XF86MonBrightnessDown" = {
          _props.allow-when-locked = true;
          spawn = [
            "brightnessctl"
            "--class=backlight"
            "set"
            "10%-"
          ];
        };

        # Overview
        "Mod+O" = {
          _props.repeat = false;
          toggle-overview = {};
        };

        # Window management
        "Mod+Q" = {
          _props.repeat = false;
          close-window = {};
        };

        # Focus columns and windows
        "Mod+Left".focus-column-left = {};
        "Mod+Down".focus-workspace-down = {};
        "Mod+Up".focus-workspace-up = {};
        "Mod+Right".focus-column-right = {};

        "Mod+H".focus-column-left = {};
        "Mod+J".focus-window-down = {};
        "Mod+K".focus-window-up = {};
        "Mod+L".focus-column-right = {};

        # Move columns and windows
        "Mod+Ctrl+Left".move-column-left = {};
        "Mod+Alt+Down".move-window-down = {};
        "Mod+Ctrl+Up".move-column-to-workspace-up = {};
        "Mod+Ctrl+Down".move-column-to-workspace-down = {};
        "Mod+Ctrl+Right".move-column-right = {};

        "Mod+Ctrl+H".move-column-left = {};
        "Mod+Alt+J".move-window-down = {};
        "Mod+Ctrl+K".move-window-up = {};
        "Mod+Ctrl+L".move-column-right = {};

        # First and last columns
        "Mod+Home".focus-column-first = {};
        "Mod+End".focus-column-last = {};
        "Mod+Ctrl+Home".move-column-to-first = {};
        "Mod+Ctrl+End".move-column-to-last = {};

        # Focus monitors
        "Mod+Shift+Left".focus-monitor-left = {};
        "Mod+Shift+Down".focus-monitor-down = {};
        "Mod+Shift+Up".focus-monitor-up = {};
        "Mod+Shift+Right".focus-monitor-right = {};

        "Mod+Shift+H".focus-monitor-left = {};
        "Mod+Shift+J".focus-monitor-down = {};
        "Mod+Shift+K".focus-monitor-up = {};
        "Mod+Shift+L".focus-monitor-right = {};

        # Move columns between monitors
        "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = {};
        "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = {};
        "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = {};
        "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = {};

        "Mod+Shift+Ctrl+H".move-column-to-monitor-left = {};
        "Mod+Shift+Ctrl+J".move-column-to-monitor-down = {};
        "Mod+Shift+Ctrl+K".move-column-to-monitor-up = {};
        "Mod+Shift+Ctrl+L".move-column-to-monitor-right = {};

        # Workspaces
        "Mod+Page_Down".focus-workspace-down = {};
        "Mod+Page_Up".focus-workspace-up = {};
        "Mod+U".focus-workspace-down = {};
        "Mod+I".focus-workspace-up = {};

        "Mod+Ctrl+Page_Down".move-column-to-workspace-down = {};
        "Mod+Ctrl+Page_Up".move-column-to-workspace-up = {};
        "Mod+Ctrl+U".move-column-to-workspace-down = {};
        "Mod+Ctrl+I".move-column-to-workspace-up = {};

        "Mod+Shift+Page_Down".move-workspace-down = {};
        "Mod+Shift+Page_Up".move-workspace-up = {};
        "Mod+Shift+U".move-workspace-down = {};
        "Mod+Shift+I".move-workspace-up = {};

        # Workspace indices
        "Mod+1".focus-workspace = [1];
        "Mod+2".focus-workspace = [2];
        "Mod+3".focus-workspace = [3];
        "Mod+4".focus-workspace = [4];
        "Mod+5".focus-workspace = [5];
        "Mod+6".focus-workspace = [6];
        "Mod+7".focus-workspace = [7];
        "Mod+8".focus-workspace = [8];
        "Mod+9".focus-workspace = [9];

        "Mod+Ctrl+1".move-column-to-workspace = [1];
        "Mod+Ctrl+2".move-column-to-workspace = [2];
        "Mod+Ctrl+3".move-column-to-workspace = [3];
        "Mod+Ctrl+4".move-column-to-workspace = [4];
        "Mod+Ctrl+5".move-column-to-workspace = [5];
        "Mod+Ctrl+6".move-column-to-workspace = [6];
        "Mod+Ctrl+7".move-column-to-workspace = [7];
        "Mod+Ctrl+8".move-column-to-workspace = [8];
        "Mod+Ctrl+9".move-column-to-workspace = [9];

        # Mouse wheel workspace navigation
        "Mod+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          focus-workspace-down = {};
        };

        "Mod+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          focus-workspace-up = {};
        };

        "Mod+Ctrl+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          move-column-to-workspace-down = {};
        };

        "Mod+Ctrl+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          move-column-to-workspace-up = {};
        };

        "Mod+WheelScrollRight".focus-column-right = {};
        "Mod+WheelScrollLeft".focus-column-left = {};
        "Mod+Ctrl+WheelScrollRight".move-column-right = {};
        "Mod+Ctrl+WheelScrollLeft".move-column-left = {};

        # Horizontal navigation using Shift + wheel
        "Mod+Shift+WheelScrollDown".focus-column-right = {};
        "Mod+Shift+WheelScrollUp".focus-column-left = {};
        "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = {};
        "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = {};

        # Column management
        "Mod+BracketLeft".consume-or-expel-window-left = {};
        "Mod+BracketRight".consume-or-expel-window-right = {};

        "Mod+Comma".consume-window-into-column = {};
        "Mod+Period".expel-window-from-column = {};

        # Column widths
        "Mod+R".switch-preset-column-width = {};
        "Mod+Shift+R".switch-preset-column-width-back = {};

        "Mod+Ctrl+Shift+R".switch-preset-window-height = {};
        "Mod+Ctrl+R".reset-window-height = {};

        "Mod+Minus".set-column-width = ["-10%"];
        "Mod+Equal".set-column-width = ["+10%"];

        "Mod+Shift+Minus".set-window-height = ["-10%"];
        "Mod+Shift+Equal".set-window-height = ["+10%"];

        # Window layout
        "Mod+F".maximize-column = {};
        "Mod+Shift+F".fullscreen-window = {};
        "Mod+M".maximize-window-to-edges = {};
        "Mod+Ctrl+F".expand-column-to-available-width = {};

        "Mod+C".center-column = {};
        "Mod+Ctrl+C".center-visible-columns = {};

        "Mod+T".toggle-window-floating = {};
        "Mod+Shift+V".switch-focus-between-floating-and-tiling = {};
        "Mod+W".toggle-column-tabbed-display = {};

        # Screenshots
        "Ctrl+Shift+1".screenshot = {};
        "Ctrl+Shift+2".screenshot-screen = {};
        "Ctrl+Shift+3".screenshot-window = {};

        # Keyboard shortcuts inhibitor
        "Mod+Escape" = {
          _props.allow-inhibiting = false;
          toggle-keyboard-shortcuts-inhibit = {};
        };

        # Quit
        "Mod+Shift+E".quit = {};
        "Ctrl+Alt+Delete".quit = {};

        # Power off monitors
        "Mod+Shift+P".power-off-monitors = {};
      };
    };
    extraConfig = ''
      include "${config.xdg.configHome}/niri/noctalia.kdl"
    '';
  };
}
