{pkgs, ...}: {
  fonts = {
    enableDefaultPackages = true;
    fontconfig.enable = true;

    packages = with pkgs; [
      (runCommand "local-fonts" {} ''
        mkdir -p $out/share/fonts
        cp -r ${../fonts}/. $out/share/fonts/
      '')
      nerd-fonts.meslo-lg
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      dejavu_fonts
      fontconfig
      freetype
      unifont
    ];
  };
}
