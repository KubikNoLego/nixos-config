{pkgs, ...}: {
  home.packages = with pkgs; [
    eza
    bat
    ripgrep
  ];
}
