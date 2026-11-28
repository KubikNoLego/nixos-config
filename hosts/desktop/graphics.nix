{ pkgs, ... }: {

  # === NVIDIA GeForce GTX 1050Ti (Pascal) ===
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;  # для 1050Ti (Pascal) используется закрытый драйвер
  };
}
