{
  pkgs,
  lib,
  ...
}: {
  # Загрузчик ноутбука (UEFI)
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = lib.mkForce "nodev";
  };

  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot";
  };
}
