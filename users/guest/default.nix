{pkgs, ...}: {
  home.username = "guest";
  home.homeDirectory = "/home/guest";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    telegram-desktop
    prismlauncher
  ];

  programs.home-manager.enable = true;
}
