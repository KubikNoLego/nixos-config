{ pkgs, ... }: {

  home.packages = with pkgs; [
    protontricks
    winetricks
    mangohud
    matugen
  ];
}