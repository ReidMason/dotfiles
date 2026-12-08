{ pkgs-unstable, ... }:
{
  name = "dotnet";
  label = "Dotnet";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        dotnet-sdk_10
        roslyn-ls
      ];
    };
}
