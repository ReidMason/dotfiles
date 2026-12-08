{
  pkgs,
  pkgs-unstable,
  lib,
  config,
  options,
  inputs,
  ...
}:
let
  module-name = "terminal";
  mkModule =
    path:
    import path {
      inherit
        pkgs
        pkgs-unstable
        lib
        config
        options
        inputs
        ;
      parent-name = module-name;
    };
in
{
  imports = map mkModule [ ./zsh.nix ];
}
