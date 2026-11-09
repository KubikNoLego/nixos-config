{pkgs, ...}: {
  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    ghostty
    xwayland-satellite
    grim
    slurp
  ];
}
