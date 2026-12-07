{
  pkgs, pkgs-unstable,
  config,
  lib,
  options,
  parent-name,
  ...
}:
let
  module = {
    module-name = "yaml";
    label = "YAML";
    config = {
      home.packages = with pkgs-unstable; [
        pkgs-unstable.yaml-language-server
      ];
    };
  };
in
{
  imports = [
    (import ../module-setup.nix {
      inherit
        config
        lib
        parent-name
        module
        ;
    })
  ];
}
