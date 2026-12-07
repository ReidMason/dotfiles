{ system, host, inputs }:
let
  mkPkgs =
    nixpkgs:
    import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
      };
    };
  pkgs = mkPkgs inputs.nixpkgs;
  pkgs-unstable = mkPkgs inputs.nixpkgs-unstable;
in
inputs.home-manager.lib.homeManagerConfiguration {
  inherit pkgs;
  extraSpecialArgs = {
    inherit inputs pkgs pkgs-unstable;
  };
  modules = [
    inputs.tmux-sessions.homeManagerModules.default
    ../../hosts/${host}/home.nix
    ../home-manager
  ];
}
