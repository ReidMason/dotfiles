{ pkgs-unstable, ... }:
{
  name = "rust";
  label = "Rust";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        rustup
        cargo-tarpaulin
      ];
    };
}
