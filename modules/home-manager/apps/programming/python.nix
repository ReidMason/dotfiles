{ pkgs-unstable, ... }:
{
  name = "python";
  label = "Python";
  groups = [ "programming" ];
  config = {
    home.packages = with pkgs-unstable; [
      (pkgs-unstable.python311.withPackages (ppkgs: [ ppkgs.requests ]))
    ];
  };
}
