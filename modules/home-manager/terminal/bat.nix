{pkgs, pkgs-unstable, config, lib, options, parent-name, ...}:
let
module = {
  module-name = "bat";
  label = "Bat";
  config = {
    home.packages = [
      pkgs-unstable.bat
    ];

    home.shellAliases = {
      cat = "bat --style=plain";
    };
  };
};
in
{
  imports = [
    (import ../module-setup.nix { inherit config lib parent-name module; })
  ];
}
