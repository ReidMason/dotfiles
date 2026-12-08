{ pkgs-unstable, config, ... }:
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
