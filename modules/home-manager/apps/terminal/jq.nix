{ pkgs-unstable, config, ... }:
{
  name = "jq";
  label = "jq";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.jq
    ];
  };
}
