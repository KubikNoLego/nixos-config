{inputs, ...}: {
  imports = [
    inputs.luciole.homeModules.default
    inputs.umbriel.homeModules.default

    ./shell/fish.nix
    ./shell/starship.nix

    ./editors/editors.nix

    ./development/git.nix
    ./development/development.nix

    ./applications/applications.nix
    ./applications/packages.nix
    ./applications/steam.nix

    ./themes/themes.nix

    ./umbriel/umbriel.nix
  ];

  programs.luciole = {
    enable = true;
  };
}
