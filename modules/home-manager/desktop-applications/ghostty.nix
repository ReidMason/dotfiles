{
  pkgs, pkgs-unstable,
  config,
  lib,
  parent-name,
  ...
}:
let
  module = {
    module-name = "ghostty";
    label = "Ghostty";
    config = {
      programs.ghostty = {
        enable = true;
        package = if pkgs.stdenv.hostPlatform.isDarwin then pkgs-unstable.ghostty-bin else pkgs-unstable.ghostty;
        enableZshIntegration = true;
        settings = {
          theme = "Catppuccin Mocha";
          font-family = "JetBrainsMono Nerd Font";
          font-size = 18;
          window-padding-x = "4,4";
          window-padding-y = "4,0";
          cursor-style = "block";
          shell-integration-features = "no-cursor";
          keybind = [
            "alt+3=text:#"
          ];
        }
        // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
          macos-icon-frame = "plastic";
          macos-option-as-alt = "left";
        };
      };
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
