{ pkgs-unstable, ... }:
{
  name = "gh";
  label = "GitHub CLI";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        pkgs-unstable.gh
      ];
    };
}
