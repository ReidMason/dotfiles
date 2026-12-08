{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "fastfetch";
  label = "Fastfetch";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.fastfetch
    ];
  };
}
