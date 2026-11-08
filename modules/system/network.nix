{ config, pkgs, ... }:

{
  # Enable networking
  networking.networkmanager.enable = true;

  services.udisks2.enable = true;
  services.dbus.enable = true;
  security.polkit.enable = true;

  services.flatpak = {
    enable = true;

    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];

    packages = [
      "app.zen_browser.zen"
      "sh.ppy.osu"
      "org.onlyoffice.desktopeditors"
      "io.dbeaver.DBeaverCommunity"
      "org.prismlauncher.PrismLauncher"
      "com.github.tchx84.Flatseal"
    ];
  };

}