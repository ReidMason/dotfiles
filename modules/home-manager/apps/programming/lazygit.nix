{ pkgs-unstable, ... }:
{
  name = "lazygit";
  label = "Lazygit";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        pkgs-unstable.lazygit
      ];
    };
}
