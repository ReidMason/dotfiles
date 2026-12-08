{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "opencode";
  label = "Opencode";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.opencode
    ];
  };
}
