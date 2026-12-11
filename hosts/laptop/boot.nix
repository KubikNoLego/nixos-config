{
  pkgs,
  lib,
  inputs,
  ...
}: {
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ];

  boot.kernelPackages =
    pkgs.cachyosKernels.linuxPackages-cachyos-bore;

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
