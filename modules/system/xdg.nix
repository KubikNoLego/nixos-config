{
  lib,
  pkgs,
  ...
}: {
  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];

    config.niri = {
      default = lib.mkDefault "gnome;gtk";
      "org.freedesktop.impl.portal.FileChooser" = lib.mkDefault "gtk";
    };
  };
}
