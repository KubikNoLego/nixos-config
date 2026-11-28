{ inputs, ... }: {

  nixpkgs.config.allowUnfree = true;

  nixpkgs.config.problems.handlers."gtk+".broken = "warn";

  nixpkgs.overlays = import ../../overlays/default.nix { inherit inputs; };

  nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.autoUpgrade = {
    enable = true;
    dates = "weekly";
  };

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 10d";
  };

  system.stateVersion = "26.05";
}