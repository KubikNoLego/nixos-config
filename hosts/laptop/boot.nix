{ pkgs, lib, ... }:
{
  # Загрузчик ноутбука (EFI). Устройство уточнено по lsblk: /dev/nvme0n1.
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.device = lib.mkForce "/dev/nvme0n1";
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.grub.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
}
