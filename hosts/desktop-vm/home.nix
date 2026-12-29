{ config, ... }:
{
  home.username = "reid";
  home.homeDirectory = "/home/reid";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  terminal.enable = true;

  hyprland.enable = true;
  noctalia.enable = true;
  hyprlock.enable = true;
  ghostty.enable = true;
  zen.enable = true;

  dotfilesDir = "${config.home.homeDirectory}/repos/dotfiles";

  nixpkgs.config.allowUnfree = true;
}
