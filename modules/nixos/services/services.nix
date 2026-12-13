{...}: {
  services.gvfs.enable = true;

  # fish — логическая оболочка пользователя kubik.
  programs.fish.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
