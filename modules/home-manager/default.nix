{ ... }:

{
  imports = [
    ./shell/fish.nix
    ./shell/starship.nix
    ./development/git.nix
    ./development/editors.nix
    ./development/development.nix
    ./desktop/applications.nix
    ./desktop/themes.nix
    ./programs/steam.nix
    ./programs/other.nix
  ];
}