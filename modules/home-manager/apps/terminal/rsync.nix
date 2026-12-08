{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "rsync";
  label = "Rsync";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.rsync
    ];
  };
}
