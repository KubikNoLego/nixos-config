{
  pkgs,
  inputs,
  ...
}: {
  xdg.portal = {
    enable = true;

    # Портал Umbriel (xdg-desktop-portal-umbriel) добавляет модуль
    # programs.umbriel из nixpkgs (в extraPortals и configPackages).
    # Здесь задаются остальные порталы.
    extraPortals = with pkgs; [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
      kdePackages.xdg-desktop-portal-kde
    ];
  };
}
