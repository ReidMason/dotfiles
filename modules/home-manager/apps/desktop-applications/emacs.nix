{ config, pkgs-unstable, ... }:
{
  name = "emacs";
  label = "Emacs with Doom (config managed like Neovim)";
  groups = [ "desktop-applications" ];
  config = {
    home.packages = [
      pkgs-unstable.emacs
      pkgs-unstable.fd
      pkgs-unstable.ripgrep
      pkgs-unstable.git
    ];

    home.file.".config/doom".source = ../../../../configs/doom;

    home.sessionVariables.DOOMDIR = "${config.home.homeDirectory}/.config/doom";

    home.sessionPath = [ "${config.home.homeDirectory}/.emacs.d/bin" ];
  };
}
