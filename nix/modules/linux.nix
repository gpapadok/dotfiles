{ config, pkgs, ...}:

{
  home.username = "gpapadok-linux";
  home.homeDirectory = "/home/gpapadok-linux";

  home.packages = with pkgs; [
    wl-clipboard
    nodejs
    php
  ];

  programs.tmux.keyMode = "vi";

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };
}
