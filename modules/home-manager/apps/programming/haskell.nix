{ pkgs-unstable, ... }:
{
  name = "haskell";
  label = "Haskell";
  groups = [ "programming" ];
  config = {
    home.packages = with pkgs-unstable; [
      ghc
      cabal-install
      haskell-language-server
    ];
  };
}
