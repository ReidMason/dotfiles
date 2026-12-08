{ pkgs-unstable, ... }:
{
  name = "vault";
  label = "Vault";
  groups = [ "server-tools" ];
  config = {
    home.packages = with pkgs-unstable; [
      vault
    ];
  };
}
