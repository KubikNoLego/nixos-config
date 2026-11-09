{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    vim
    wget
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
    alejandra
    nixd
  ];
}
