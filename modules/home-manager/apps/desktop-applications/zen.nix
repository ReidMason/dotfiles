{ inputs, pkgs, ... }:
{
  name = "zen";
  label = "Zen Browser";
  groups = [ "desktop-applications" ];
  config.home.packages = [ inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default ];
}
