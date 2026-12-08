{ pkgs-unstable, lib, ... }:
{
  name = "golang";
  label = "Golang";
  groups = [ "programming" ];
  config = {
      home.packages =
        with pkgs-unstable;
        [
          go
          sqlc
          goose
          air
          gopls
          gotools
          golangci-lint
        ]
        ++ [ (lib.hiPrio pkgs-unstable.gcc) ];
    };
}
