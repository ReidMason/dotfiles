{ lib, pkgs, ... }:
let
  theme = import ../../theme.nix;
in
{
  name = "jankyborders";
  label = "JankyBorders";
  groups = [ "desktop-applications" ];
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    services.jankyborders = {
      enable = true;
      settings = {
        width = theme.borderWidth;
        hidpi = "on";
        active_color = "0xffcba6f7"; # Catppuccin Mocha Mauve
        inactive_color = "0xff6c7086"; # Catppuccin Mocha Overlay0
      };
    };
  };
}
