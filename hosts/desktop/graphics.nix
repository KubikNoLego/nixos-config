{...}: {
  # Видеодрайверы ПК (NVIDIA-only). Базовые настройки NVIDIA —
  # в modules/nixos/hardware/nvidia.nix, общая графика —
  # в modules/nixos/hardware/graphics.nix.
  services.xserver.videoDrivers = ["nvidia"];
}
