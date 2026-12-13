{pkgs, ...}: {
  # nix-ld: запуск заранее собранных динамических бинарных файлов,
  # не собранных через Nix.
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    zlib
    openssl
    stdenv.cc.cc.lib
    vulkan-loader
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
