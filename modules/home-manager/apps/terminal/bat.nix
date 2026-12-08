{ pkgs-unstable, ... }:
{
  name = "bat";
  label = "Bat";
  groups = [ "terminal" ];
  config = {
    home.packages = [ pkgs-unstable.bat ];
    home.shellAliases.cat = "bat --style=plain";
  };
}
