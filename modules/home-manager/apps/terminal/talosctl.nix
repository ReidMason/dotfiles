{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "talosctl";
  label = "Talosctl";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.talosctl
    ];
  };
}
