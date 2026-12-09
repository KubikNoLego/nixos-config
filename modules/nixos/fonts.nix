{ pkgs, ... }: {

  fonts = {
    enableDefaultPackages = true;
    fontconfig.enable = true;

    packages = with pkgs; [
      # Локальные шрифты
      (stdenvNoCC.mkDerivation {
        pname = "local-fonts";
        version = "1.0";

        src = ./fonts;

        installPhase = ''
          mkdir -p $out/share/fonts
          cp -r $src/. $out/share/fonts/
        '';
      })
      nerd-fonts.meslo-lg
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      dejavu_fonts
      fontconfig
      liberation_ttf
      freetype
      unifont
    ];
  };
}
