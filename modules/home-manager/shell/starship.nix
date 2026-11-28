{ ... }: {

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
}