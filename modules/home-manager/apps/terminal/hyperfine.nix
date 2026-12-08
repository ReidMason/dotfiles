{ pkgs-unstable, config, ... }:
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
