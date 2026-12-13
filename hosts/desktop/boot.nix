{...}: {
  # Диск установки GRUB для ПК. Общие параметры загрузчика и ядро
  # (CachyOS BORE) задаются в modules/nixos/core/boot.nix.
  #
  # TODO: при возможности замените "/dev/sda" на стабильный идентификатор
  # (например, /dev/disk/by-id/...), чтобы конфигурация не зависела
  # от порядка enumerации дисков.
  boot.loader.grub.device = "/dev/sda";
}
