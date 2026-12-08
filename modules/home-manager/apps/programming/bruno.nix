{ pkgs-unstable, ... }:
{
  name = "bruno";
  label = "Bruno";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        bruno
      ];
    };
}
