{
  pkgs,
  inputs,
  ...
}: {
  home.username = "guest";
  home.homeDirectory = "/home/guest";
  home.stateVersion = "26.05";

  imports = [
    inputs.umbriel.homeModules.default
    ../../modules/home-manager/umbriel/umbriel.nix
    ../../modules/home-manager/applications/applications.nix
  ];

  home.packages = with pkgs; [
    telegram-desktop
    prismlauncher
  ];

  programs.home-manager.enable = true;
}
