{ pkgs-unstable, config, ... }:
{
  name = "dust";
  label = "Dust";
  groups = [ "terminal" ];
  config = {
    home.packages = [
      pkgs-unstable.dust
    ];
  };
}
