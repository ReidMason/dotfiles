{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
{
  name = "rex";
  label = "Rex";
  groups = [ "terminal" ];
  config = {
    xdg.configFile."rex/init.lua".source =
      config.lib.file.mkOutOfStoreSymlink "${config.dotfilesDir}/configs/rex/init.lua";
  };
}
