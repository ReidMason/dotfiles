{ pkgs-unstable, ... }:
{
  name = "ollama";
  label = "Ollama";
  groups = [ "desktop-applications" ];
  config.home.packages = [ pkgs-unstable.ollama ];
}
