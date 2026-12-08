{ pkgs-unstable, ... }:
{
  name = "yaml";
  label = "YAML";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        pkgs-unstable.yaml-language-server
      ];
    };
}
