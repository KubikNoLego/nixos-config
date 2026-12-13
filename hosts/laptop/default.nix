{inputs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./graphics.nix
    ./power.nix

    ../../modules/nixos/core/nix.nix
    ../../modules/nixos/core/boot.nix
    ../../modules/nixos/core/locale.nix
    ../../modules/nixos/core/networking.nix
    ../../modules/nixos/core/users.nix
    ../../modules/nixos/core/security.nix
    ../../modules/nixos/hardware/graphics.nix
    ../../modules/nixos/hardware/nvidia.nix
    ../../modules/nixos/desktop/umbriel.nix
    ../../modules/nixos/desktop/noctalia.nix
    ../../modules/nixos/desktop/portals.nix
    ../../modules/nixos/desktop/fonts.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/services/services.nix
    ../../modules/nixos/services/development.nix
    ../../modules/nixos/services/optional.nix

    inputs.noctalia.nixosModules.default
    inputs.nix-flatpak.nixosModules.nix-flatpak
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.extraSpecialArgs = {inherit inputs;};
  home-manager.backupFileExtension = ".bak";
  home-manager.users.kubik = import ../../users/kubik/default.nix;

  networking.hostName = "laptop";
}
