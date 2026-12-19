{pkgs, ...}: {
  # Umbriel — единственный Wayland-композитор на обеих машинах.
  programs.umbriel.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
    QT_PLUGIN_PATH = "${pkgs.kdePackages.kio}/lib/qt-6/plugins";
    XDG_DATA_DIRS = [
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    ];
  };

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    grim
    slurp
    libsecret
  ];
}
