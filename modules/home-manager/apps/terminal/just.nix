{ pkgs-unstable, config, ... }:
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
