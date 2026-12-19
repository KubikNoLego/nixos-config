{pkgs, ...}: {
  # Энергопотребление
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Экономия энергии Wi-Fi
  networking.networkmanager.wifi.powersave = true;

  # Исправление Deep Power Saving для RTL8821CE
  boot.extraModprobeConfig = ''
    options rtw88_core disable_lps_deep=1
  '';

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
