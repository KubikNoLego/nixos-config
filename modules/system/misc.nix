{
  pkgs,
  inputs,
  ...
}: {
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    neovim
    wget
    yazi
    ffmpeg
    p7zip
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide
    bat
    eza
    glib
    nixd
    alejandra
  ];

  nix.nixPath = ["nixpkgs=${inputs.nixpkgs}"];

  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/kubik/.steam/compatibilitytools.d";
  };

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
  nixpkgs.overlays = [
    inputs.millennium.overlays.default
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.autoUpgrade.enable = true;
  system.autoUpgrade.dates = "weekly";

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 10d";
  };

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };
  programs.nix-ld.enable = true;
  programs.fish.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.localsend.enable = true;

  system.stateVersion = "26.05";
}
