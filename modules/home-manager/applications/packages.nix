{
  lib,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    kid3
    btop
    firefox
    telegram-desktop
    mpv
    vesktop
    yt-dlp
    obs-studio
    obsidian

    qbittorrent
    haruna
    dbgate
    eza
    bat
    ripgrep

    nodejs
    nixd
    alejandra
    basedpyright
    ruff
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    gcc
    pkg-config

    glib.dev
    gtk3.dev
    gtk3
    gsettings-desktop-schemas
    webkitgtk_4_1.dev
    librsvg.dev
    zlib
    localsend
    librsvg
    lazygit
    libreoffice

    upscayl
    kdePackages.kdenlive
    krita

    heroic
    lutris
    cava
    vitetris
    protonplus
    kdePackages.okular
    kdePackages.gwenview
    adw-gtk3
    kdePackages.qtsvg
    kdePackages.kio-extras
    kdePackages.qt6ct
    qt6Packages.qt6ct
    kdePackages.plasma-integration
  ];

  home.sessionVariables.PKG_CONFIG_PATH = with pkgs;
    lib.concatStringsSep ":" [
      (lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
        glib
        gtk3
        webkitgtk_4_1
        librsvg
        pango
        cairo
        atk
        gdk-pixbuf
        harfbuzz
        freetype
        fontconfig
        libsoup_3
        dbus
      ])
      "${zlib.dev}/share/pkgconfig"
    ];
}
