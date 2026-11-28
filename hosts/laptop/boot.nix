{ pkgs, ... }: {

  # Загрузчик ноутбука (EFI). Перед пересборкой уточните устройство загрузки
  # на реальном железе — на ноутбуках обычно не /dev/sda.
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.device = "/dev/sda";  # TODO: уточнить устройство на ноутбуке
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
}