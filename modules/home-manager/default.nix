{inputs, ...}: {
  imports = [
    inputs.luciole.homeModules.default
    inputs.umbriel.homeModules.default

    ./shell/fish.nix
    ./shell/starship.nix
    ./development/git.nix
    ./development/editors.nix
    ./development/development.nix
    ./desktop/applications.nix
    ./desktop/themes.nix
    ./desktop/niri.nix
    ./desktop/umbriel.nix
    ./programs/steam.nix
    ./programs/other.nix
  ];
  programs.luciole = {
    enable = true;
  };
}
