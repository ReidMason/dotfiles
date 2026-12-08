{ lib }:
let
  groups = [
    "terminal"
    "programming"
    "server-tools"
    "desktop-environments"
    "desktop-applications"
  ];
in
{
  inherit groups;

  module =
    { config, ... }:
    {
      config.assertions =
        let
          duplicates = lib.unique (
            lib.filter (name: lib.count (n: n == name) config.dotfiles.appNames > 1) config.dotfiles.appNames
          );
        in
        map (name: {
          assertion = false;
          message = "app ${name} is declared more than once";
        }) duplicates;

      options = {
        dotfiles.appGroups = lib.mkOption {
          type = lib.types.attrsOf (lib.types.listOf (lib.types.enum groups));
          default = { };
          internal = true;
        };
        dotfiles.appNames = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          internal = true;
        };
      }
      // lib.genAttrs groups (group: {
        enable = lib.mkEnableOption "all ${group} apps";
      });
    };

  mkApp =
    app:
    args@{ config, ... }:
    let
      declared = app args;
      name = declared.name;
    in
    {
      options.${name} = {
        enable = lib.mkEnableOption declared.label;
      }
      // (declared.options or { });

      config = lib.mkMerge [
        {
          dotfiles.appNames = [ name ];
          dotfiles.appGroups.${name} = declared.groups;
          assertions = [
            {
              # deepSeq forces the group enum check so a bad group fails evaluation
              assertion = builtins.deepSeq config.dotfiles.appGroups.${name} true;
              message = "app ${name} has invalid groups";
            }
          ];
        }
        {
          ${name}.enable = lib.mkDefault (
            lib.any (group: config.${group}.enable) config.dotfiles.appGroups.${name}
          );
        }
        (lib.mkIf config.${name}.enable declared.config)
      ];
    };

  discoverApps =
    dir:
    lib.filter (path: lib.hasSuffix ".nix" (toString path)) (lib.filesystem.listFilesRecursive dir);
}
