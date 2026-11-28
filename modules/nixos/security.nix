{ ... }: {

  security.polkit.enable = true;

  environment.etc."polkit-1/rules.d/40-nopasswd-kubik.rules".text = ''
    polkit.addRule(function(action, subject) {
      if (subject.user == "kubik") {
        return polkit.Result.YES;
      }
    });
  '';
}