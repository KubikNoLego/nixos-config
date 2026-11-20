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
      kdePackages.xdg-desktop-portal-kde
    ];

    config.niri = {
      default = lib.mkForce ["kde" "gtk"];

      "org.freedesktop.impl.portal.FileChooser" = ["kde"];
    };
  };
}
