{ pkgs-unstable, config, ... }:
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
