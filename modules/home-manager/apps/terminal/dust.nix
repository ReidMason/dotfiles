{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "dust";
  label = "Dust";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.dust
    ];
  };
}
