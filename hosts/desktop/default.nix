{inputs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./graphics.nix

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

  networking.hostName = "desktop";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    backupFileExtension = ".bak";
    users.kubik = import ../../users/kubik/default.nix;
  };

  users.users.guest = {
    isNormalUser = true;
    description = "Temporary user";
    extraGroups = [
      "networkmanager"
      "video"
      "render"
    ];
  };

  home-manager.users.guest = import ../../users/guest/default.nix;
}
