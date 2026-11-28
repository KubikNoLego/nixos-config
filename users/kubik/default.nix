{ config, lib, pkgs, ... }:

let
  hm = ../../modules/home-manager;
in {
  home.username = "kubik";
  home.homeDirectory = "/home/kubik";
  home.stateVersion = "26.05";

  imports = [
    (hm + "/default.nix")
  ];

  home.file.".npmrc".text = ''
    prefix=${config.home.homeDirectory}/.npm-global
  '';

  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "never";
  };

  home.activation.niriConfig = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    niriConfig="$HOME/.config/niri/config.kdl"
    niriConfigSource="${../../modules/nixos/niri/config.kdl}"

    # Noctalia's Niri template adds and removes its include in this file.
    if [ -L "$niriConfig" ]; then
      niriConfigTarget="$(readlink -f "$niriConfig" || true)"
      if [ ! -e "$niriConfig" ] || [[ "$niriConfigTarget" == /nix/store/* ]]; then
        $DRY_RUN_CMD rm -- "$niriConfig"
      fi
    fi

    if [ ! -e "$niriConfig" ]; then
      $DRY_RUN_CMD install -Dm644 "$niriConfigSource" "$niriConfig"
    fi
  '';

  programs.home-manager.enable = true;
}