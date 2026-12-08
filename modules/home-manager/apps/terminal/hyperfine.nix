{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "hyperfine";
  label = "Hyperfine";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.hyperfine
    ];
  };
}
