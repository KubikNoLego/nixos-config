{
  lib,
  pkgs,
  inputs,
  ...
}: {
  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
  };

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    recommendedServices.enable = true;
  };

  programs.umbriel.enable = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
    QT_PLUGIN_PATH = "${pkgs.kdePackages.kio}/lib/qt-6/plugins";
    XDG_DATA_DIRS = [
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    ];
  };
  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    ghostty
    xwayland-satellite
    grim
    slurp
  ];

  services.gvfs.enable = true;

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
      kdePackages.xdg-desktop-portal-kde
    ];

    config.niri = {
      default = lib.mkForce ["kde" "gnome" "gtk"];

      "org.freedesktop.impl.portal.FileChooser" = ["luciole" "gtk"];
      "org.freedesktop.impl.portal.ScreenCast" = ["gnome"];
    };
  };

  services.redis.servers."".enable = true;

  environment.sessionVariables.STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/kubik/.steam/compatibilitytools.d";

  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  programs.fish.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.localsend.enable = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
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
