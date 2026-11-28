{ pkgs, ... }: {

  programs.steam = {
    enable = true;
    package = pkgs.millennium-steam;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    extraPackages = with pkgs; [
      protontricks
      winetricks
      mangohud
      fontconfig
      freetype
    ];
  };

  programs.gamemode.enable = true;
}