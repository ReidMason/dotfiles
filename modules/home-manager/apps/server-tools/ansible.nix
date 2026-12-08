{ pkgs-unstable, ... }:
{
  name = "ansible";
  label = "Ansible";
  groups = [ "server-tools" ];
  config = {
    home.packages = [
      pkgs-unstable.ansible
    ];
  };
}
