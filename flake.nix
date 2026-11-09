{
  description = "NixOS with Niri and Noctalia";

  inputs = {
    nix-flatpak.url = "github:gmodena/nix-flatpak";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    noctalia.url = "github:noctalia-dev/noctalia";

    millennium.url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    noctalia,
    home-manager,
    nix-flatpak,
    ...
  } @ inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs;
      };

      modules = [
        ./hosts/default/hardware-configuration.nix
        ./hosts/default/configuration.nix
        noctalia.nixosModules.default
        home-manager.nixosModules.default
        nix-flatpak.nixosModules.nix-flatpak
      ];
    };
  };
}
