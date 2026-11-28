{ config, lib, modulesPath, ... }: {

  # TODO: сгенерировать на ноутбуке командой `sudo nixos-generate-config --file hardware-configuration.nix`
  # и вставить сюда содержимое (файловые системы, UUID, swap, обнаруженное оборудование).
  # Не копировать этот файл с desktop — оборудование ноутбука отличается.

  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # Заполнить после получения hardware-configuration.nix для ноутбука:
  # boot.initrd.availableKernelModules = [ ... ];
  # boot.kernelModules = [ ... ];
  # fileSystems."/" = { ... };
  # swapDevices = [ ... ];
  # nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  # hardware.cpu.intel.updateMicrocode = ...;  # или amd, в зависимости от CPU
}