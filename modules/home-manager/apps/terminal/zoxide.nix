{ pkgs-unstable, config, ... }:
{
  name = "zoxide";
  label = "Zoxide";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.zoxide
    ];
    programs.zoxide = {
      enable = true;
      package = pkgs-unstable.zoxide;
    };
    home.shellAliases = {
      cd = "z";
    };
  };
}
