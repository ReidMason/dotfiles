{
  config,
  pkgs,
  lib,
  ...
}:
{
  home.username = "vera";
  home.homeDirectory = "/home/vera";
  home.stateVersion = "24.05";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  home.packages = [ ];

  python.enable = true;

  node.enable = true;

  golang.enable = true;
  rust.enable = true;

  terminal.enable = true;
  helm.enable = true;

  rex-server.enable = true;

  ssh.enable = true;

  gh.enable = true;

  chromium.enable = true;

  dotfilesDir = "${config.home.homeDirectory}/repos/dotfiles";

  nixpkgs.config.allowUnfree = true;
}
