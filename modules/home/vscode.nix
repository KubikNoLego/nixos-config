{ pkgs, ... }:

{
  programs.vscode = {
    enable = true;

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

        # Терминал
        "terminal.integrated.fontFamily" = "JetBrainsMono Nerd Font";
        "terminal.integrated.fontSize" = 13;
        "terminal.integrated.lineHeight" = 1.4;

        # Заголовок окна
        "window.title" = "\${dirty}\${rootName} — \${appName}";
        "workbench.startupEditor" = "welcomePage";

        "nix.serverPath"= "nixd";
        "nix.enableLanguageServer"= true;
        "nixpkgs"= {
          "expr"= "import <nixpkgs> { }";
        };
        "formatting"= {
          "command"= [ "alejandra" ];
        };
        "options"= {
          "home-manager"= {
            "expr"= "(builtins.getFlake \"/absolute/path/to/flake\").homeConfigurations.<name>.options";
          };
          "nixos"= {
            "expr"= "(builtins.getFlake \"/absolute/path/to/flake\").nixosConfigurations.<name>.options";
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
}
