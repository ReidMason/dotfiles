{ pkgs, ... }:
{
  name = "hyprlock";
  label = "Hyprlock";
  groups = [ "desktop-environments" ];
  config = {
    programs.hyprlock = {
      enable = true;
      extraConfig = builtins.readFile ../../../../configs/hypr/hyprlock.conf;
    };
    home.packages = [
      pkgs.inter
      pkgs.playerctl
    ];
  };
}
