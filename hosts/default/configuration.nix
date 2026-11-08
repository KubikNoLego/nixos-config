# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ../../modules/system/boot.nix
      ../../modules/system/drivers.nix
      ../../modules/system/network.nix
      ../../modules/system/users.nix
      ../../modules/system/misc.nix
      ../../modules/system/display.nix
      ../../modules/system/fonts.nix
      ../../modules/system/polkit.nix
      ../../modules/system/steam.nix
      ../../modules/system/noctalia-config.nix
      ../../modules/system/niri.nix
      ../../modules/system/noctalia.nix
      ../../modules/system/xdg.nix
      ../../modules/system/nix-ld.nix
    ];

}
