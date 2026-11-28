{ pkgs, ... }: {

  # TODO: заполнить видеодрайвер ноутбука.
  # Не копировать настройки десктопа — видеокарта ноутбука может отличаться
  # (например, встроенная Intel/AMD или гибридная графика).

  # hardware.graphics.enable = true;
  # services.xserver.videoDrivers = [ ... ];
  # hardware.nvidia = { ... };  # если применимо
}