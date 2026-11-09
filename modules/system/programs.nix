{...}: {
  environment.sessionVariables.STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/kubik/.steam/compatibilitytools.d";

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  programs.fish.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.localsend.enable = true;
}
