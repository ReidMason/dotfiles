{ pkgs-unstable, ... }:
{
  name = "git";
  label = "Git";
  groups = [ "programming" "terminal" ];
  config = {
      programs.git = {
        enable = true;
        package = pkgs-unstable.git;
        settings = {
          user = {
            name = "Reid Mason";
            email = "maddogshain132@gmail.com";
          };
          alias = {
            sm = "switch main";
            up = "!git fetch && git pull";
            dt = "checkout --detach";
            lg = "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)' --all";
          };
        };
      };

      home.shellAliases = {
        g = "git";
      };
    };
}
