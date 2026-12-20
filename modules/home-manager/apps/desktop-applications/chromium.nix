{ pkgs-unstable, ... }:
{
  name = "chromium";
  label = "Chromium";
  groups = [ "desktop-applications" ];
  config.home.packages = [ pkgs-unstable.chromium ];
}
