{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "btop";
  label = "Btop";
  groups = [ "terminal" ];
  config = {
    home.packages = with pkgs-unstable; [
      btop
    ];

    programs.btop = {
      enable = true;
      package = pkgs-unstable.btop;
      settings = {
        theme_background = false;
      };
    };
  };
}
