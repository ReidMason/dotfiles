{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "cursor-cli";
  label = "Cursor CLI";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.cursor-cli
    ];
  };
}
