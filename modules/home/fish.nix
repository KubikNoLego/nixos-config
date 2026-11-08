
{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting ""
      set -gx EDITOR nvim
      set -gx VISUAL nvim
      if status is-interactive; and command -q fastfetch
        fastfetch
        zoxide init fish | source
      end
    '';

    shellAliases = {
      ls = "eza --icons";
      ll = "eza -lah --icons";
      lt = "eza --icons --tree";
      cat = "bat";
      grep = "rg";
      cd = "z";
    };

    shellAbbrs = {
      ".." = "cd ..";
      "..." = "cd ../..";
    };
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      scan_timeout = 100;
      add_newline = false;

      character = {
        success_symbol = "[❯](bold cyan)";
        error_symbol = "[❯](bold red)";
      };

      directory = {
        truncation_length = 3;
        fish_style_pwd_dir_length = 1;
      };

      git_branch = {
        symbol = " ";
      };
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    defaultCommand = "fd --type f --hidden --follow --exclude .git";
    defaultOptions = [
      "--height=40%"
      "--layout=reverse"
      "--border"
    ];
  };

  home.packages = with pkgs; [
    eza
    bat
    ripgrep
    fd
    fzf
    zoxide
    starship
    fastfetch
    neovim
    yazi
  ];
}
