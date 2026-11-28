{ pkgs, ... }: {

  # Общая графическая инфраструктура для всех устройств.

  hardware.graphics.enable = true;

  hardware.graphics.extraPackages = with pkgs; [
    libglvnd
  ];
}