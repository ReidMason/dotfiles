{ pkgs-unstable, config, ... }:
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
