{ ... }: {

  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting ""
      set -gx EDITOR nvim
      set -gx VISUAL nvim
      if status is-interactive; and command -q fastfetch
        fastfetch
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
}