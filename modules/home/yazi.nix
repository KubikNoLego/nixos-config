{pkgs, ...}:
{
  programs.yazi = {
    enable = true;
    flavors = {
      dark = "noctalia";
      light = "noctalia";
    };
    enableFishIntegration = true;
  };
}