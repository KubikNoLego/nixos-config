{config, ...}: {
  # === NVIDIA GeForce GTX 1050Ti (Pascal) ===
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
  };
}
