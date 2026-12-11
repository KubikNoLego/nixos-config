{inputs, ...}: {
  nixpkgs.config.allowUnfree = true;

  nixpkgs.config.problems.handlers."gtk+".broken = "warn";

  nix.nixPath = ["nixpkgs=${inputs.nixpkgs}"];

  nix.settings = {
    experimental-features = ["nix-command" "flakes"];

    substituters = [
      "https://cache.lantian.pub/lantian"
      "https://cache.nixos.org"
    ];

    trusted-public-keys = [
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };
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
