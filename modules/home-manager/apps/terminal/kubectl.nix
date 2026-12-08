{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "kubectl";
  label = "Kubectl";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.kubectl
      pkgs-unstable.kubeseal
    ];
    home.shellAliases = {
      k = "kubectl";
      kn = "kubectl config set-context --current --namespace";
    };
  };
}
