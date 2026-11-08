{ config, pkgs, ... }:

{
  # === Noctalia общие настройки ===
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    recommendedServices.enable = true;
  };

  # === Нетология: панель (waybar) ===
  # Если используете waybar как панель для Noctalia, раскомментируйте и настройте:
  # programs.waybar = {
  #   enable = true;
  #   # modules = [ ... ];
  # };

  # === Нетология: обои / wallpaper ===
  # Укажите путь к вашему обою:
  # services.noctalia.wallpaper = "/home/kubik/Wallpapers/your-wallpaper.jpg";

  # === Нетология: тема и цветовая схема ===
  # services.noctalia.theme = "noctalia";
  # services.noctalia.accentColor = "#f6b8a9";

  # === Нетология: шрифты ===
  # services.noctalia.font = "JetBrainsMono Nerd Font";
  # services.noctalia.fontSize = 12;

  # === Нетология: курсор ===
  # services.noctalia.cursorTheme = "Bibata-Modern-Ice";
  # services.noctalia.cursorSize = 24;

  # === Нетология: галочки / уведомления ===
  services.dunst = {
    enable = true;
    # geometry = "300x5-30+30";
    # transparency = 0;
  };
}