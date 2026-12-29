{ pkgs-unstable, ... }:
{
  name = "noctalia";
  label = "Noctalia";
  groups = [ "desktop-environments" ];
  config.programs.noctalia = {
    enable = true;
    package = pkgs-unstable.noctalia;
    settings.lockscreen.enabled = false;
  };
}
