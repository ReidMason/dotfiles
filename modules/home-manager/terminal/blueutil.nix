# Bluetooth cli for Macos
{
  pkgs, pkgs-unstable,
  config,
  lib,
  options,
  parent-name,
  ...
}:
let
  module = {
    module-name = "blueutil";
    label = "Blueutil";
    config = {
      home.packages = with pkgs-unstable; [
        blueutil
      ];
    };
  };
in
{
  imports = [
    (import ../module-setup.nix {
      inherit
        config
        lib
        parent-name
        module
        ;
    })
  ];
}
