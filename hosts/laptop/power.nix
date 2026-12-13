{pkgs, ...}: {
  # Энергопотребление
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Экономия энергии Wi-Fi
  networking.networkmanager.wifi.powersave = true;

  # Драйвер Lenovo
  boot.kernelModules = ["ideapad_laptop"];

  # Поведение крышки
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
  };

  # Утилиты ноутбука
  environment.systemPackages = with pkgs; [
    brightnessctl
    powertop
    lm_sensors
    pciutils
    upower
  ];
}
