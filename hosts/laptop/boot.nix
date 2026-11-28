{ pkgs, ... }: {

  # TODO: заполнить загрузчик для ноутбука (EFI / GRUB / systemd-boot).
  # Не копировать настройки ПК без проверки — устройство загрузки может отличаться
  # от /dev/sda, а ноутбуки обычно используют EFI.

  # boot.loader.grub.enable = true;
  # boot.loader.grub.device = "/dev/sda";
  # boot.loader.efi.canTouchEfiVariables = true;

  # boot.kernelPackages = pkgs.linuxPackages_latest;
}