{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "just";
  label = "Just";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.just
    ];
  };
}
