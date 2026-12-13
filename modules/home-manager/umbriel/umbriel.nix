{
  config,
  lib,
  osConfig,
  ...
}: {
  programs.umbriel = {
    enable = true;

    settings =
      {
        # ---------------------------------------------------------------
        # General
        # ---------------------------------------------------------------

        general = {
          autostart = ["noctalia"];
        };

        # ---------------------------------------------------------------
        # Input
        # ---------------------------------------------------------------

        input = {
          keyboard = {
            layout = "us,ru";
            options = "grp:caps_toggle,compose:ralt,ctrl:nocaps";
            numlock_toggle = true;
          };

          touchpad = {
            tap = true;
            tap_and_drag = true;
            drag_lock = "timeout";
            natural_scroll = true;
            sensitivity = 0.2;
            scroll_method = "two_finger";
            disable_while_typing = true;
            disable_on_external_mouse = true;
          };
        };

        # ---------------------------------------------------------------
        # Layout
        # ---------------------------------------------------------------

        layout = {
          mode = "scrolling";
          gap = 12;
          extent_presets = [
            0.33333
            0.5
            0.66667
          ];

          scrolling.default_extent_fraction = 0.5;
        };

        include.optional.files = [
          "${config.xdg.configHome}/umbriel/noctalia.toml"
        ];

        # ---------------------------------------------------------------
        # Appearance
        # ---------------------------------------------------------------

        appearance = {
          prefer_no_csd = true;
          border_width = 3;
          corner_radius = 12;

          shadow = {
            enabled = true;
            softness = 30;
            offset_x = 0;
            offset_y = 5;
          };
        };

        # ---------------------------------------------------------------
        # Window rules
        # ---------------------------------------------------------------

        window_rule = [
          # WezTerm: стандартная ширина колонки
          {
            match.app_id = "^org[.]wezfurlong[.]wezterm$";
            default_scrolling_extent = 0.5;
          }

          # Firefox Picture-in-Picture
          {
            match = {
              app_id = "^firefox$";
              title = "^Picture-in-Picture$";
            };

            default_floating = true;
            default_maximize = false;
            default_position = {
              x = 20;
              y = 20;
              anchor = "bottom_right";
            };
          }

          # Скругление и размытие Ghostty
          {
            match.app_id = "^com[.]mitchellh[.]ghostty$";
            blur = true;
          }

          {
            match.app_id = "^kitty$";
            blur = true;
          }

          # Размытие Zed Editor
          {
            match.app_id = "^dev[.]zed[.]Zed$";
            blur = true;
            blur_optimized = false;
            blur_ignore_alpha = 0.01;
          }
        ];

        # ---------------------------------------------------------------
        # Noctalia layer rules
        # ---------------------------------------------------------------

        layer_rule = [
          {
            match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";

            blur = true;
            blur_ignore_alpha = 0.4;
            blur_popups = true;
          }

          {
            match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";

            blur_optimized = false;
          }
        ];

        # ---------------------------------------------------------------
        # Hot corners
        # ---------------------------------------------------------------

        hot_corners = {
          top_left.enabled = false;
          top_right.enabled = false;
          bottom_left.enabled = false;
          bottom_right.enabled = false;
        };

        # ---------------------------------------------------------------
        # Keybindings
        # ---------------------------------------------------------------

        keybinds = {
          # Help
          "Mod+Shift+Slash" = "cheatsheet-toggle";

          # Applications
          "Mod+Return" = "spawn kitty";
          "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
          "Mod+Shift+Return" = "spawn noctalia msg panel-toggle wallpaper";
          "Mod+Shift+Q" = "spawn noctalia msg panel-toggle session";

          # Lock screen
          "Super+Alt+L" = {
            action = "spawn swaylock";
            allow_when_locked = true;
          };

          "Super+Alt+S" = {
            action = "spawn pkill orca || exec orca";
            allow_when_locked = true;
          };

          # Volume
          "XF86AudioRaiseVolume" = {
            action = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
            allow_when_locked = true;
          };

          "XF86AudioLowerVolume" = {
            action = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
            allow_when_locked = true;
          };

          "XF86AudioMute" = {
            action = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            allow_when_locked = true;
            repeat = false;
          };

          "XF86AudioMicMute" = {
            action = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
            allow_when_locked = true;
            repeat = false;
          };

          # Media
          "XF86AudioPlay" = {
            action = "spawn playerctl play-pause";
            allow_when_locked = true;
          };

          "XF86AudioStop" = {
            action = "spawn playerctl stop";
            allow_when_locked = true;
          };

          "XF86AudioPrev" = {
            action = "spawn playerctl previous";
            allow_when_locked = true;
          };

          "XF86AudioNext" = {
            action = "spawn playerctl next";
            allow_when_locked = true;
          };

          # Brightness
          "XF86MonBrightnessUp" = {
            action = "spawn brightnessctl --class=backlight set +10%";
            allow_when_locked = true;
          };

          "XF86MonBrightnessDown" = {
            action = "spawn brightnessctl --class=backlight set 10%-";
            allow_when_locked = true;
          };

          # Overview
          "Mod+O" = {
            action = "overview-toggle";
            repeat = false;
          };

          # Window management
          "Mod+Q" = {
            action = "window-close";
            repeat = false;
          };

          # Focus
          "Mod+Left" = "window-focus-left";
          "Mod+Right" = "window-focus-right";
          "Mod+Up" = "workspace-previous";
          "Mod+Down" = "workspace-next";

          "Mod+H" = "window-focus-left";
          "Mod+L" = "window-focus-right";
          "Mod+J" = "window-focus-down";
          "Mod+K" = "window-focus-up";

          #Screenshot
          "Ctrl+Shift+1" = {
            action = "spawn noctalia msg screenshot-region";
            repeat = false;
          };
          "Ctrl+Shift+2" = {
            action = "spawn noctalia msg screenshot-fullscreen";
            repeat = false;
          };
          "Ctrl+Shift+3" = {
            action = "spawn noctalia msg screenshot-window";
            repeat = false;
          };

          # Move windows and columns
          "Mod+Ctrl+Left" = "column-move-left";
          "Mod+Ctrl+Right" = "column-move-right";

          "Mod+Alt+Down" = "window-move-down";
          "Mod+Ctrl+K" = "window-move-up";
          "Mod+Alt+J" = "window-move-down";

          "Mod+Ctrl+Up" = "column-move-to-workspace-previous";
          "Mod+Ctrl+Down" = "column-move-to-workspace-next";

          "Mod+Ctrl+H" = "column-move-left";
          "Mod+Ctrl+L" = "column-move-right";

          # First and last columns
          "Mod+Home" = "column-focus-first";
          "Mod+End" = "column-focus-last";
          "Mod+Ctrl+Home" = "column-move-to-first";
          "Mod+Ctrl+End" = "column-move-to-last";

          # Outputs
          "Mod+Shift+Left" = "output-focus-left";
          "Mod+Shift+Right" = "output-focus-right";
          "Mod+Shift+Up" = "output-focus-up";
          "Mod+Shift+Down" = "output-focus-down";

          "Mod+Shift+H" = "output-focus-left";
          "Mod+Shift+L" = "output-focus-right";
          "Mod+Shift+K" = "output-focus-up";
          "Mod+Shift+J" = "output-focus-down";

          # Move columns between outputs
          "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
          "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";
          "Mod+Shift+Ctrl+Up" = "column-move-to-output-up";
          "Mod+Shift+Ctrl+Down" = "column-move-to-output-down";

          "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
          "Mod+Shift+Ctrl+L" = "column-move-to-output-right";
          "Mod+Shift+Ctrl+K" = "column-move-to-output-up";
          "Mod+Shift+Ctrl+J" = "column-move-to-output-down";

          # Workspaces
          "Mod+Page_Down" = "workspace-next";
          "Mod+Page_Up" = "workspace-previous";
          "Mod+U" = "workspace-next";
          "Mod+I" = "workspace-previous";

          "Mod+Ctrl+Page_Down" = "column-move-to-workspace-next";
          "Mod+Ctrl+Page_Up" = "column-move-to-workspace-previous";
          "Mod+Ctrl+U" = "column-move-to-workspace-next";
          "Mod+Ctrl+I" = "column-move-to-workspace-previous";

          # Workspace indices
          "Mod+1" = "workspace-switch 1";
          "Mod+2" = "workspace-switch 2";
          "Mod+3" = "workspace-switch 3";
          "Mod+4" = "workspace-switch 4";
          "Mod+5" = "workspace-switch 5";
          "Mod+6" = "workspace-switch 6";
          "Mod+7" = "workspace-switch 7";
          "Mod+8" = "workspace-switch 8";
          "Mod+9" = "workspace-switch 9";

          # Move columns to workspaces
          "Mod+Ctrl+1" = "column-move-to-workspace 1";
          "Mod+Ctrl+2" = "column-move-to-workspace 2";
          "Mod+Ctrl+3" = "column-move-to-workspace 3";
          "Mod+Ctrl+4" = "column-move-to-workspace 4";
          "Mod+Ctrl+5" = "column-move-to-workspace 5";
          "Mod+Ctrl+6" = "column-move-to-workspace 6";
          "Mod+Ctrl+7" = "column-move-to-workspace 7";
          "Mod+Ctrl+8" = "column-move-to-workspace 8";
          "Mod+Ctrl+9" = "column-move-to-workspace 9";

          # Mouse wheel workspace navigation
          "Mod+WheelDown" = {
            action = "workspace-next";
          };

          "Mod+WheelUp" = {
            action = "workspace-previous";
          };

          "Mod+Ctrl+WheelDown" = "column-move-to-workspace-next";
          "Mod+Ctrl+WheelUp" = "column-move-to-workspace-previous";

          # Column management
          "Mod+BracketLeft" = "window-consume-or-expel-left";
          "Mod+BracketRight" = "window-consume-or-expel-right";

          "Mod+Comma" = "window-consume-left";
          "Mod+Period" = "window-consume-or-expel-right";

          # Column widths
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-primary-extent-back";

          "Mod+Ctrl+Shift+R" = "window-cycle-secondary-extent";

          "Mod+Minus" = "window-modify-primary-extent -0.1";
          "Mod+Equal" = "window-modify-primary-extent +0.1";

          "Mod+Shift+Minus" = "window-modify-secondary-extent -0.1";
          "Mod+Shift+Equal" = "window-modify-secondary-extent +0.1";

          # Window layout
          "Mod+F" = "window-toggle-maximize";
          "Mod+Shift+F" = "window-toggle-fullscreen";
          "Mod+M" = "window-toggle-maximize-to-edges";

          "Mod+C" = "column-center";

          "Mod+T" = {
            action = "window-toggle-floating";
            repeat = false;
          };

          "Mod+Shift+V" = {
            action = "window-focus-switch-floating";
            repeat = false;
          };

          "Mod+W" = {
            action = "column-toggle-tabbed";
            repeat = false;
          };

          # Keyboard shortcuts inhibitor
          "Mod+Escape" = {
            action = "shortcuts-inhibit-toggle";
            repeat = false;
          };

          # Quit
          "Mod+Shift+E" = "session-quit";
          "Ctrl+Alt+Delete" = "session-quit";

          # Power off monitors
          "Mod+Shift+P" = "dpms-off";
        };
      }
      // lib.optionalAttrs (osConfig.networking.hostName == "laptop") {
        # PRIME offload на ноутбуке: рендеринг через Intel GPU, NVIDIA
        # GPU игнорируется (у Umbriel нет прямого аналога render-drm-device).
        drm.ignored_pci_addresses = ["0000:01:00.0"];
      };
  };
}
