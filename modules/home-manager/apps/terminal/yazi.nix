{ pkgs-unstable, config, ... }:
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
