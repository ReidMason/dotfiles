{ ... }:
{
  name = "hyprland";
  label = "Hyprland";
  groups = [ "desktop-environments" ];
  config = {
    wayland.windowManager.hyprland = {
      enable = true;
      # Installed by modules/nixos/desktop.nix
      package = null;
      portalPackage = null;
      configType = "lua";
      extraConfig = builtins.readFile ../../../../configs/hypr/hyprland.lua;
    };
  };
}
