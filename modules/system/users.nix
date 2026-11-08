{ config, pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."kubik" = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "kubik";
    extraGroups = [ "networkmanager" "wheel" "input" ];
    packages = with pkgs; [];
  };
}