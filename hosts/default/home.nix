{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ../../modules/home/ghostty.nix
    ../../modules/home/fish.nix
    ../../modules/home/fastfetch.nix
    ../../modules/home/git.nix
    ../../modules/home/neovim.nix
    ../../modules/home/steam.nix
    ../../modules/home/uv.nix
    ../../modules/home/vscode.nix
    ../../modules/home/yazi.nix
    ../../modules/home/mimeApps.nix
  ];

  home.username = "kubik";
  home.homeDirectory = "/home/kubik";

  home.stateVersion = "26.05";

  home.file.".npmrc".text = ''
    prefix=${config.home.homeDirectory}/.npm-global
  '';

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

  home.sessionVariables.GSETTINGS_SCHEMA_DIR = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";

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

  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "never";
  };

  home.activation.niriConfig = lib.hm.dag.entryAfter ["linkGeneration"] ''
    niriConfig="$HOME/.config/niri/config.kdl"
    niriConfigSource="${../../modules/system/niri/config.kdl}"

    # Noctalia's Niri template adds and removes its include in this file.
    if [ -L "$niriConfig" ]; then
      niriConfigTarget="$(readlink -f "$niriConfig" || true)"
      if [ ! -e "$niriConfig" ] || [[ "$niriConfigTarget" == /nix/store/* ]]; then
        $DRY_RUN_CMD rm -- "$niriConfig"
      fi
    fi

    if [ ! -e "$niriConfig" ]; then
      $DRY_RUN_CMD install -Dm644 "$niriConfigSource" "$niriConfig"
    fi
  '';

  programs.home-manager.enable = true;

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      gtk-theme = "adw-gtk3";
      color-scheme = "prefer-dark";
    };
  };
}
