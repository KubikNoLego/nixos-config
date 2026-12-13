{
  inputs,
  pkgs,
  ...
}: {
  # CachyOS BORE kernel — общий для всех устройств.
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ];

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore;

  # Общие параметры GRUB. Специфичные для устройства параметры (диск, EFI)
  # задаются в hosts/<device>/boot.nix.
  boot.loader.grub = {
    enable = true;
    # Использовать переданные пути к устройствам вместо опроса blkid
    # (требуется для btrfs subvolumes).
    fsIdentifier = "provided";
    useOSProber = true;
  };
}
