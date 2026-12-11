{inputs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./graphics.nix
    ./hardware.nix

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
