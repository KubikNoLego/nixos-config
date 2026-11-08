{...}: {
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    recommendedServices.enable = true;
  };
  services.dunst = {
    enable = true;
  };
}
