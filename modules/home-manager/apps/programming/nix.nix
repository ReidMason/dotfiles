{ pkgs-unstable, ... }:
{
  name = "nix-language";
  label = "Nix-language";
  groups = [ "programming" ];
  config = {
      home.packages = [
        pkgs-unstable.nixd
      ];
    };
}
