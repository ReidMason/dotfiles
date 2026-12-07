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
    module-name = "docker";
    label = "Docker";
    config = {
      home.packages = [
        pkgs-unstable.docker-compose-language-service
        pkgs-unstable.docker
        pkgs-unstable.docker-compose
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
