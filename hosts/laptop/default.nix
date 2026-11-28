{inputs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./graphics.nix
    ./hardware.nix
    ./laptop.nix

    ../../modules/nixos/nix.nix
    ../../modules/nixos/bootloader.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/fonts.nix
    ../../modules/nixos/graphics-common.nix
    ../../modules/nixos/security.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/services.nix

    inputs.noctalia.nixosModules.default
    inputs.nix-flatpak.nixosModules.nix-flatpak
    inputs.home-manager.nixosModules.home-manager
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.extraSpecialArgs = { inherit inputs; };
  home-manager.backupFileExtension = ".bak";
  home-manager.users.kubik = import ../../users/kubik/default.nix;

  networking.hostName = "laptop";
}
