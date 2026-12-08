{ pkgs-unstable, ... }:
{
  name = "obsidian";
  label = "Obsidian";
  groups = [ "desktop-applications" ];
  config.home.packages = [ pkgs-unstable.obsidian ];
}
