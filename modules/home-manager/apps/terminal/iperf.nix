{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "iperf";
  label = "Iperf";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.iperf
    ];
  };
}
