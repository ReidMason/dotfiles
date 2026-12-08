{ inputs, system }:
let
  utils = import ../modules/utils;

  evalHost =
    module:
    utils.home-config-builder {
      inherit inputs system;
      host = "fixture";
      hostModule = {
        imports = [
          ./fixtures/base.nix
          module
        ];
      };
    };

  inspect =
    module:
    let
      hm = evalHost module;
      evaluates = (builtins.tryEval (builtins.deepSeq hm.activationPackage.drvPath true)).success;
    in
    {
      inherit evaluates;
      isEnabled = app: evaluates && hm.config.${app}.enable;
    };

  tmuxOnly = inspect { tmux.enable = true; };
  terminalGroup = inspect { terminal.enable = true; };
  nothing = inspect { };
  undeclared = inspect { no-such-app.enable = true; };
in
{
  "app enabled directly is enabled" = tmuxOnly.evaluates && tmuxOnly.isEnabled "tmux";
  "app not requested stays disabled" = nothing.evaluates && !(nothing.isEnabled "tmux");
  "group enables its apps" = terminalGroup.evaluates && terminalGroup.isEnabled "tmux";
  "undeclared option fails evaluation" = !undeclared.evaluates;
}
