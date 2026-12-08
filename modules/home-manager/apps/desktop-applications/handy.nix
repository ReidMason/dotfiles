{ pkgs-unstable, ... }:
{
  name = "handy";
  label = "Handy";
  groups = [ "desktop-applications" ];
  config.home.packages = [ pkgs-unstable.handy ];
}
