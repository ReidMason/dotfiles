{ pkgs-unstable, ... }:
{
  name = "node";
  label = "NodeJs";
  groups = [ "programming" ];
  config = {
      home.packages = with pkgs-unstable; [
        nodejs
        pnpm
        prettierd
        typescript
        typescript-language-server
        tailwindcss-language-server
        astro-language-server
      ];
    };
}
