{...}: {
  # Необязательные сервисы (Redis, Throne). Включены для сохранения
  # существующего поведения. Если они не нужны, уберите импорт этого
  # модуля из hosts/<device>/default.nix.
  services.redis.servers."".enable = true;

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };
}
