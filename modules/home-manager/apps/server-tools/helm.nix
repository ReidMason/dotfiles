{ pkgs-unstable, ... }:
{
  name = "helm";
  label = "Helm";
  groups = [ "server-tools" ];
  config = {
    home.packages = [
      pkgs-unstable.kubernetes-helm
    ];
  };
}
