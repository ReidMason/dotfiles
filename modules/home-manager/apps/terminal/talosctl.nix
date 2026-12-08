{ pkgs-unstable, config, ... }:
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
