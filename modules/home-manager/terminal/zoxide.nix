{ pkgs, pkgs-unstable, config, lib, options, parent-name, ... }:
let
  module = {
    module-name = "zoxide";
    label = "Zoxide";
    config = {
      home.packages = [
        pkgs-unstable.zoxide
      ];
      programs.zoxide = {
        enable = true;
        package = pkgs-unstable.zoxide;
      };
      home.shellAliases = {
        cd = "z";
      };
    };
  };
in
{
  imports = [
    (import ../module-setup.nix { inherit config lib parent-name module; })
  ];
} 