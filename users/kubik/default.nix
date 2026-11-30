{
  config,
  lib,
  pkgs,
  ...
}: let
  hm = ../../modules/home-manager;
in {
  home.username = "kubik";
  home.homeDirectory = "/home/kubik";
  home.stateVersion = "26.05";

  imports = [
    (hm + "/default.nix")
  ];

  home.file.".npmrc".text = ''
    prefix=${config.home.homeDirectory}/.npm-global
  '';

  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "never";
  };

  programs.home-manager.enable = true;
}
