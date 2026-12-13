{...}: {
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = ["kubik"];

    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
  };

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    recommendedServices.enable = true;
  };
}
