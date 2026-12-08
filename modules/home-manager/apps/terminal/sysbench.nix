{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "sysbench";
  label = "Sysbench";
  groups = [ "terminal" ];
  config = {
    home.packages = with pkgs-unstable; [
      sysbench
    ];

    home.shellAliases = {
      sysbench-cpu = "sysbench --threads=\"$(nproc)\" cpu run";
    };
  };
}
