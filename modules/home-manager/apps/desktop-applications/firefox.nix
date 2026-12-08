{ pkgs-unstable, ... }:
{
  name = "firefox";
  label = "Firefox";
  groups = [ "desktop-applications" ];
  config.home.packages = [ pkgs-unstable.firefox ];
}
