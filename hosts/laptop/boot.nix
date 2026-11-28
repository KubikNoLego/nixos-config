{ pkgs, lib, ... }: {
# Загрузчик ноутбука (EFI). Устройство уточнено по lsblk: /dev/nvme0n1.
# device удален — для EFI-режима GRUB не нужен дисковое устройство,
# он загружается через EFI переменные (efiSupport + canTouchEfiVariables)

boot.loader.grub.enable = true;
boot.loader.grub.efiSupport = true;
boot.loader.efi.canTouchEfiVariables = true;
}
