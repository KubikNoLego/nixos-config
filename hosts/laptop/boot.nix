{lib, ...}: {
  # EFI-загрузка ноутбука. Общие параметры GRUB и ядро (CachyOS BORE)
  # задаются в modules/nixos/core/boot.nix.
  boot.loader.grub = {
    efiSupport = true;
    device = lib.mkForce "nodev";
  };

  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot";
  };
}
