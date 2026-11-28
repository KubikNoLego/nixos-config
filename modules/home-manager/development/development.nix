{ ... }: {

  programs.uv = {
    enable = true;
    settings = {
      python-downloads = "auto";
      python-preference = "system";
    };
  };
}