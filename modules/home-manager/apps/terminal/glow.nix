{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "glow";
  label = "Glow";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.glow
    ];
  };
}
