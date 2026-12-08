{ config, pkgs, ... }:
{
  home.username = "reid";
  home.homeDirectory = "/home/reid";

  home.stateVersion = "24.05"; # Please read the comment before changing.

  home.packages = [ ];

  zsh.enable = true;
  tmux.enable = false;

  git.enable = true;
  neovim.enable = true;

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
