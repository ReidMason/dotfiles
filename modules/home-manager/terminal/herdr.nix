{
  pkgs, pkgs-unstable,
  config,
  lib,
  options,
  parent-name,
  ...
}:
let
  tabKeys = {
    j = 1;
    k = 2;
    l = 3;
    semicolon = 4;
  };
  tabBindings = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (key: number: ''
      [[keys.command]]
      key = "prefix+${key}"
      type = "shell"
      command = "herdr tab focus $(herdr tab list | ${pkgs.jq}/bin/jq -r --arg ws \"$HERDR_ACTIVE_WORKSPACE_ID\" '.result.tabs[] | select(.workspace_id == $ws and .number == ${toString number}) | .tab_id')"
    '') tabKeys
  );
  module = {
    module-name = "herdr";
    label = "Herdr";
    config = {
      home.packages = [
        pkgs-unstable.herdr
      ];

      xdg.configFile."herdr/config.toml".text = ''
        onboarding = false

        [keys]
        prefix = "ctrl+space"
        reload_config = ["prefix+shift+r"]
        split_vertical = ["prefix+v"]
        split_horizontal = ["prefix+h"]
        focus_pane_left = ["prefix+left"]
        focus_pane_down = ["prefix+down"]
        focus_pane_up = ["prefix+up"]
        focus_pane_right = ["prefix+right"]

        ${tabBindings}
      '';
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
