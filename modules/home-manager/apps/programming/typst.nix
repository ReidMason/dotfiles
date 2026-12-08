{ pkgs-unstable, ... }:
{
  name = "typst";
  label = "Typst";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        typst
        tinymist
      ];
    };
}
