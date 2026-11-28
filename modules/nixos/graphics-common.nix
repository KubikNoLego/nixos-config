{pkgs, ...}: {
  # Общая графическая инфраструктура для всех устройств.

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.graphics.extraPackages = with pkgs; [
    libglvnd
  ];
}
