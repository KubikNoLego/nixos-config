{...}: {
  # Видеодрайверы ноутбука: Intel (modesetting) + NVIDIA (PRIME offload).
  # Базовые настройки NVIDIA — в modules/nixos/hardware/nvidia.nix,
  # общая графика — в modules/nixos/hardware/graphics.nix.
  services.xserver.videoDrivers = [
    "modesetting"
    "nvidia"
  ];

  hardware.nvidia.prime = {
    offload = {
      enable = true;
      enableOffloadCmd = true;
    };

    intelBusId = "PCI:0:2:0";
    nvidiaBusId = "PCI:1:0:0";
  };
}
