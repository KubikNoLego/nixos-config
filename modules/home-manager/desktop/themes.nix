{ lib, pkgs, ... }: {

  home.packages = with pkgs; [
    btop
    firefox
    telegram-desktop
    mpv
    imv
    vesktop
    yt-dlp
    obs-studio

    nodejs
    nixd
    alejandra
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
    librsvg
    lazygit

    upscayl
    kdePackages.kdenlive
    krita

    millennium
    heroic
    lutris
    cava
    vitetris
    kdePackages.dolphin
    nautilus
    adw-gtk3
    kdePackages.qtsvg
    kdePackages.kio-extras
    kdePackages.qt6ct
    qt6Packages.qt6ct
    kdePackages.plasma-integration
  ];

  home.sessionVariables.GSETTINGS_SCHEMA_DIR =
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";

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

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 18;

    gtk.enable = true;
    x11.enable = true;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      gtk-theme = "adw-gtk3";
      color-scheme = "prefer-dark";
    };
  };
}