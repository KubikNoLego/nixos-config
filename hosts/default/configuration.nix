{inputs, ...}: {
  imports = [
    ../../modules/system/boot.nix
    ../../modules/system/display.nix
    ../../modules/system/drivers.nix
    ../../modules/system/fonts.nix
    ../../modules/system/network.nix
    ../../modules/system/nix-ld.nix
    ../../modules/system/nix.nix
    ../../modules/system/niri.nix
    ../../modules/system/noctalia.nix
    ../../modules/system/packages.nix
    ../../modules/system/polkit.nix
    ../../modules/system/programs.nix
    ../../modules/system/steam.nix
    ../../modules/system/users.nix
    ../../modules/system/xdg.nix
  ];

  nix.settings = {
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];

    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nixpkgs.config.problems.handlers."gtk+".broken = "warn";

  services.redis.servers."".enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit inputs;
    };
    backupFileExtension = ".bak";
    users.kubik = import ./home.nix;
  };
}
