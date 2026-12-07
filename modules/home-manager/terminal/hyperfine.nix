{
  pkgs, pkgs-unstable,
  config,
  lib,
  parent-name,
  ...
}:
let
  module = {
    module-name = "hyperfine";
    label = "Hyperfine";
    config = {
      home.packages = [
        pkgs-unstable.hyperfine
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
