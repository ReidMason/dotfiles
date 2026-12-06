{
  config,
  lib,
  parent-name,
  ...
}:
let
  module = {
    module-name = "rex";
    label = "Rex";
    config = {
      xdg.configFile."rex/init.lua".source =
        config.lib.file.mkOutOfStoreSymlink "${config.dotfilesDir}/configs/rex/init.lua";
    };
  };
in
{
  imports = [
    (import ../module-setup.nix {
      inherit
        config
        lib
        parent-name
        module
        ;
    })
  ];
}
