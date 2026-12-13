{config, ...}: {
  # Базовые настройки NVIDIA, общие для всех устройств.
  # Устройно-зависимые параметры (videoDrivers, PRIME) задаются
  # в hosts/<device>/graphics.nix.
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
  };
}
