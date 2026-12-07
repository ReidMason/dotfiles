{
  pkgs, pkgs-unstable,
  config,
  lib,
  parent-name,
  ...
}:
let
  module = {
    module-name = "opencode";
    label = "Opencode";
    config = {
      home.packages = [
        pkgs-unstable.opencode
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
