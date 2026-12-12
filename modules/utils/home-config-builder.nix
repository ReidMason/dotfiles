{
  system,
  host,
  inputs,
  hostModule ? ../../hosts/${host}/home.nix,
}:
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
    inputs.rex.homeManagerModules.default
    hostModule
    ../home-manager
  ];
}
