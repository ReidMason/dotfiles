{ self, nixpkgs, pkgs, pkgs-unstable, ... }:
{
  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Automatically garbage-collect old store paths to keep /nix/store in check.
  nix.gc = {
    automatic = true;
    interval = { Weekday = 0; Hour = 3; Minute = 0; };
    options = "--delete-older-than 7d";
  };

  system.configurationRevision = self.rev or self.dirtyRev or null;

  # Used for backwards compatibility. please read the changelog
  # before changing: `darwin-rebuild changelog`.
  system.stateVersion = 4;

  # The platform the configuration will be used on.
  # If you're on an Intel system, replace with "x86_64-darwin"
  nixpkgs.hostPlatform = "aarch64-darwin";

  # Declare the user that will be running `nix-darwin`.
  users.users.reid = {
    name = "reid";
    home = "/Users/reid";
  };

  networking.hostName = "macos";

  system.primaryUser = "reid";

  system.defaults = {
    dock.autohide = true;
    dock.persistent-apps = [
      "/Applications/Zen.app"
      "/Applications/Rex.app"
      "/System/Applications/Mail.app"
    ];

    finder.AppleShowAllFiles = true;
    finder.ShowPathbar = true;
    finder.ShowStatusBar = true;
    finder.AppleShowAllExtensions = true;

    NSGlobalDomain.AppleInterfaceStyle = "Dark";
    NSGlobalDomain.KeyRepeat = 2;
  };

  nix-homebrew = {
    enable = true;
    user = "reid";
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    brews = [ "macmon" ];
    casks = [
      "rex-app"
      "vorssaint"
    ];
    onActivation.cleanup = "uninstall";
  };

  environment.systemPackages = [ pkgs.home-manager ];

  programs.zsh.enable = true;
}
