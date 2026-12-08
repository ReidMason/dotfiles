{ pkgs-unstable, config, ... }:
{
  name = "rsync";
  label = "Rsync";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.rsync
    ];
  };
}
