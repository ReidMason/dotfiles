{
  pkgs,
  pkgs-unstable,
  lib,
  config,
  options,
  inputs,
  ...
}:
let
  module-name = "terminal";
  mkModule =
    path:
    import path {
      inherit
        pkgs
        pkgs-unstable
        lib
        config
        options
        inputs
        ;
      parent-name = module-name;
    };
in
{
<<<<<<< HEAD
  imports = map mkModule [ ./zsh.nix ];
=======
  imports =
    map mkModule [
      ./starship.nix
      ./cursor-cli.nix
      ./eza.nix
      ./tmux.nix
      ./btop.nix
      ./neovim.nix
      ./sysbench.nix
      ./dust.nix
      ./glow.nix
      ./zoxide.nix
      ./kubectl.nix
      ./iperf.nix
      ./rsync.nix
      ./fastfetch.nix
      ./talosctl.nix
      ./just.nix
      ./television.nix
      ./yazi.nix
      ./herdr.nix
      ./rex.nix
      ./opencode.nix
      ./claude-code.nix
      ./hyperfine.nix
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin (
      map mkModule [
        ./blueutil.nix
      ]
    );
>>>>>>> app-groups
}
