{pkgs, ...}: {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  programs.vscode = {
    enable = false;

    profiles.default = {
      # === Настройки settings.json ===
      userSettings = {
        # Тема оформления
        "workbench.colorTheme" = "Catppuccin Mocha";
        "workbench.iconTheme" = "catppuccin-mocha";
        "workbench.tree.renderIndentGuides" = "on";

        # Редактор / шрифт
        "editor.fontFamily" = "JetBrainsMono Nerd Font";
        "editor.fontSize" = 16;
        "editor.fontLigatures" = true;
        "editor.lineHeight" = 1.6;
        "editor.cursorBlinking" = "expand";
        "editor.cursorStyle" = "line";
        "editor.renderWhitespace" = "boundary";
        "editor.renderLineHighlight" = "all";
        "editor.wordWrap" = "off";
        "editor.scrollBeyondLastLine" = false;
        "editor.minimap.enabled" = true;
        "editor.minimap.renderCharacters" = false;
        "editor.formatOnSave" = true;
        "editor.defaultFormatter" = "esbenp.prettier-vscode";
        "[nix]" = {
          "editor.defaultFormatter" = "jnoortheen.nix-ide";
        };

        # Терминал
        "terminal.integrated.fontFamily" = "JetBrainsMono Nerd Font";
        "terminal.integrated.fontSize" = 13;
        "terminal.integrated.lineHeight" = 1.4;

        # Заголовок окна
        "window.title" = "$${dirty}$${rootName} — $${appName}";
        "workbench.startupEditor" = "welcomePage";

        "nix.serverPath" = "nixd";
        "nix.enableLanguageServer" = true;
        "nix.serverSettings" = {
          nixd = {
            nixpkgs.expr = "import (builtins.getFlake (builtins.toString ./.)).inputs.nixpkgs { }";
            formatting.command = ["alejandra"];
            options = {
              nixos.expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.desktop.options";
              "home-manager".expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.desktop.options.home-manager.users.type.getSubOptions []";
            };
          };
        };
      };

      # Расширения
      extensions = with pkgs.vscode-extensions; [
        catppuccin.catppuccin-vsc
        esbenp.prettier-vscode
        dbaeumer.vscode-eslint
        saoudrizwan.claude-dev
        ms-python.python
        ms-python.vscode-pylance
        ms-python.debugpy
        formulahendry.auto-rename-tag
        formulahendry.code-runner
        ecmel.vscode-html-css
        ms-vscode-remote.remote-containers
        redhat.vscode-yaml
        ms-azuretools.vscode-docker
        jnoortheen.nix-ide
      ];
    };
  };

  programs.zed-editor = {
    enable = true;

    extensions = [
      "nix"
      "sql"
      "python"
      "rust"
      "toml"
      "dockerfile"
      "ruff"
    ];

    userSettings = {
      # Editor
      buffer_font_family = "JetBrainsMono Nerd Font";
      buffer_font_size = 16;
      buffer_line_height = {
        custom = 1.6;
      };
      vim_mode = true;

      format_on_save = "on";
      soft_wrap = "none";

      language_models = {
        openai_compatible = {
          ProxyAPI = {
            api_url = "https://api.proxyapi.ru/v1";

            available_models = [
              {
                name = "deepseek/deepseek-v4.1-flash";
                display_name = "DeepSeek V4.1 Flash";
                max_tokens = 1050000;
              }
              {
                name = "qwen/qwen4-35b-a3b";
                display_name = "Qwen4 35B A3B";
                max_tokens = 1050000;
              }
              {
                name = "qwen/qwen3-coder-next";
                display_name = "Qwen3 Coder Next";
                max_tokens = 262144;
              }
            ];
          };
        };
      };

      # Agent
      agent = {
        default_model = {
          provider = "ProxyAPI";
          model = "qwen/qwen4-35b-a3b";
          enable_thinking = false;
        };

        commit_message_model = {
          provider = "ProxyAPI";
          model = "qwen/qwen4-35b-a3b";
          enable_thinking = false;
        };

        default_profile = "ask";

        tool_permissions = {
          tools = {
            terminal.default = "allow";
          };
        };

        favorite_models = [];
        model_parameters = [];
      };

      # Terminal
      terminal = {
        font_family = "JetBrainsMono Nerd Font";
        font_size = 13;
        line_height = {
          custom = 1.4;
        };
      };

      edit_predictions = {
        provider = "copilot";
      };

      languages = {
        Rust = {
          language_servers = [
            "rust-analyzer"
          ];
        };
        Python = {
          language_servers = [
            "basedpyright"
            "ruff"
          ];

          format_on_save = "on";

          code_actions_on_format = {
            "source.organizeImports.ruff" = true;
          };

          formatter = {
            language_server = {
              name = "ruff";
            };
          };
        };
        Nix = {
          language_servers = [
            "nixd"
            "!nil"
          ];

          formatter = {
            external = {
              command = "alejandra";
              arguments = [
                "--quiet"
                "--"
              ];
            };
          };
        };
      };

      lsp = {
        rust-analyzer = {
          initialization_options = {
            check.command = "clippy";

            inlayHints = {
              maxLength = 100;

              closureReturnTypeHints.enable = "always";

              lifetimeElisionHints = {
                enable = "skip_trivial";
                useParameterNames = true;
              };
            };
          };
        };
        basedpyright = {
          settings.basedpyright.analysis = {
            diagnosticMode = "workspace";
            typeCheckingMode = "basic";
            autoImportCompletions = true;
            useLibraryCodeForTypes = true;
            diagnosticSeverityOverrides = {
              reportOptionalMemberAccess = "none";
              reportOptionalCall = "none";
              reportAttributeAccessIssue = "none";
            };
          };
        };
        nixd.settings = {
          nixpkgs.expr = "import (builtins.getFlake (builtins.toString ./.)).inputs.nixpkgs { }";

          formatting.command = [
            "alejandra"
          ];

          options = {
            nixos.expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.desktop.options";

            "home-manager".expr = "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.desktop.options.home-manager.users.type.getSubOptions []";
          };
        };
      };
    };
  };
}
