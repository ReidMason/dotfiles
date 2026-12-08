{ pkgs-unstable, config, ... }:
{
  name = "opencode";
  label = "Opencode";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.opencode
    ];
  };
}
