{ pkgs, ... }:

{
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    glib
    nss
    nspr
    atk
    at-spi2-atk
    dbus
    libX11
    libXcomposite
    libXdamage
    libXext
    libXfixes
    libXrandr
    mesa
    expat
    libxcb
    libxkbcommon
    systemd
    alsa-lib
    libgbm
  ];
}