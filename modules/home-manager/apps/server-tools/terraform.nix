{ pkgs-unstable, ... }:
{
  name = "terraform";
  label = "Terraform";
  groups = [ "server-tools" ];
  config = {
      home.packages = [
        pkgs-unstable.terraform
        pkgs-unstable.terraform-lsp
      ];
    };
}
