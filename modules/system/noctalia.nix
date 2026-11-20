{...}: {
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    recommendedServices.enable = true;
  };
  environment.sessionVariables.QT_QPA_PLATFORMTHEME = "qt6ct";
}
