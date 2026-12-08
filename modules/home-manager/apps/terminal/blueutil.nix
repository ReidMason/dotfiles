# Bluetooth cli for Macos
{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "blueutil";
  label = "Blueutil";
  groups = [ "terminal" ];
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    home.packages = [ pkgs-unstable.blueutil ];
  };
}
