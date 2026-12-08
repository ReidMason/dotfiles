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

  # Declares one `enable` per Group and the registry that validates App Groups and App name uniqueness.
  module =
    { config, ... }:
    {
      options = {
        dotfiles.appGroups = lib.mkOption {
          type = lib.types.attrsOf (lib.types.uniq (lib.types.listOf (lib.types.enum groups)));
          default = { };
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
          dotfiles.appGroups.${name} = declared.groups;
          assertions = [
            {
              assertion = builtins.deepSeq config.dotfiles.appGroups.${name} true;
              message = "app ${name} has invalid groups or a duplicate name";
            }
          ];
        }
        {
          ${name}.enable = lib.mkDefault (lib.any (group: config.${group}.enable) config.dotfiles.appGroups.${name});
        }
        (lib.mkIf config.${name}.enable declared.config)
      ];
    };

  discoverApps =
    dir: lib.filter (path: lib.hasSuffix ".nix" (toString path)) (lib.filesystem.listFilesRecursive dir);
}
