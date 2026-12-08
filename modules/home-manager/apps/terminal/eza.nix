{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "eza";
  label = "Eza";
  groups = [ "terminal" ];
  config = {
    home.packages = with pkgs-unstable; [
      eza
    ];

    home.shellAliases = {
      ls = "eza -lh --icons --no-user --group-directories-first";
      ll = "eza -lah --group --icons --no-time --group-directories-first";
      tree = "eza --tree --icons --no-user --no-time --group-directories-first";
    };
  };
}
