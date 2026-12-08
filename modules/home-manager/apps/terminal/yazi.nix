{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "yazi";
  label = "Yazi";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.yazi
    ];
  };
}
