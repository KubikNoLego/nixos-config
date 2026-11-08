{ config, pkgs, ... }:

{
  services.greetd.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
  };

}