{ pkgs, ... }: {

  users.users."kubik" = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "kubik";
    extraGroups = [ "networkmanager" "wheel" "input" ];
  };
}