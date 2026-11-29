{pkgs, ...}: {
  home.packages = with pkgs; [
    qbittorrent
    haruna
    eza
    bat
    ripgrep
  ];
}
