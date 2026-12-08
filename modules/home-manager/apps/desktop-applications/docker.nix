{ pkgs-unstable, ... }:
{
  name = "docker";
  label = "Docker";
  groups = [ "desktop-applications" ];
  config.home.packages = [
    pkgs-unstable.docker-compose-language-service
    pkgs-unstable.docker
    pkgs-unstable.docker-compose
  ];
}
