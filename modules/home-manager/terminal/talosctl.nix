{ pkgs, pkgs-unstable, config, lib, options, parent-name, ... }:
let
  module = {
    module-name = "talosctl";
    label = "Talosctl";
    config = {
      home.packages = [
        pkgs-unstable.talosctl
      ];
    };
  };
in
{
  imports = [
    (import ../module-setup.nix { inherit config lib parent-name module; })
  ];
} 