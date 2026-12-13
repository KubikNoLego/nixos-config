{pkgs, ...}: {
  # Umbriel — единственный Wayland-композитор на обеих машинах.
  programs.umbriel.enable = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
    QT_PLUGIN_PATH = "${pkgs.kdePackages.kio}/lib/qt-6/plugins";
    XDG_DATA_DIRS = [
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    ];
  };

  # Утилиты десктоп-сессии: XWayland для X11-приложений и
  # grim/slurp для скриншотов (используются экосистемой Umbriel/Noctalia).
  environment.systemPackages = with pkgs; [
    xwayland-satellite
    grim
    slurp
  ];
}
