{ inputs, system }:
let
  utils = import ../modules/utils;
  appLib = import ../modules/home-manager/app-lib.nix { inherit (inputs.nixpkgs) lib; };

  alpha =
    { ... }:
    {
      name = "alpha";
      label = "Alpha";
      groups = [ "terminal" ];
      config = { };
    };
  multi =
    { ... }:
    {
      name = "multi";
      label = "Multi";
      groups = [
        "terminal"
        "programming"
      ];
      config = { };
    };
  withOptions =
    { lib, ... }:
    {
      name = "withopts";
      label = "With options";
      groups = [ ];
      options.flavour = lib.mkOption {
        type = lib.types.str;
        default = "plain";
      };
      config = { };
    };
  darwinOnly =
    { lib, pkgs, ... }:
    {
      name = "darwinonly";
      label = "Darwin only";
      groups = [ ];
      config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        home.file.darwin-only.text = "darwin";
      };
    };
  miscased =
    { ... }:
    {
      name = "miscased";
      label = "Miscased";
      groups = [ "Terminal" ];
      config = { };
    };
  unknownGroup =
    { ... }:
    {
      name = "unknowngroup";
      label = "Unknown group";
      groups = [ "no-such-group" ];
      config = { };
    };

  evalHost =
    modules:
    utils.home-config-builder {
      inherit inputs system;
      host = "fixture";
      hostModule = {
        imports = [ ./fixtures/base.nix ] ++ modules;
      };
    };

  inspect =
    modules:
    let
      hm = evalHost modules;
      evaluates = (builtins.tryEval (builtins.deepSeq hm.activationPackage.drvPath true)).success;
    in
    {
      inherit evaluates hm;
      isEnabled = app: evaluates && hm.config.${app}.enable;
    };

  apps = map appLib.mkApp;

  tmuxOnly = inspect [ { tmux.enable = true; } ];
  terminalGroup = inspect [ { terminal.enable = true; } ];
  nothing = inspect [ ];
  undeclared = inspect [ { no-such-app.enable = true; } ];

  alphaGroupOn = inspect (apps [ alpha ] ++ [ { terminal.enable = true; } ]);
  alphaCarvedOut = inspect (
    apps [ alpha ]
    ++ [
      {
        terminal.enable = true;
        alpha.enable = false;
      }
    ]
  );
  alphaExplicit = inspect (apps [ alpha ] ++ [ { alpha.enable = true; } ]);
  alphaIdle = inspect (apps [ alpha ]);
  multiViaSecond = inspect (apps [ multi ] ++ [ { programming.enable = true; } ]);
  multiNoGroup = inspect (apps [ multi ]);
  withOptionsOn = inspect (
    apps [ withOptions ]
    ++ [
      {
        withopts.enable = true;
        withopts.flavour = "spicy";
      }
    ]
  );
  darwinOnlyOn = inspect (apps [ darwinOnly ] ++ [ { darwinonly.enable = true; } ]);
  miscasedGroup = inspect (apps [ miscased ] ++ [ { miscased.enable = true; } ]);
  unknownGroupApp = inspect (apps [ unknownGroup ] ++ [ { unknowngroup.enable = true; } ]);
  duplicate = inspect (
    apps [
      alpha
      alpha
    ]
    ++ [ { alpha.enable = true; } ]
  );
  batCarvedOut = inspect [
    {
      terminal.enable = true;
      bat.enable = false;
    }
  ];
  terminalApps = [
    "blueutil"
    "btop"
    "claude-code"
    "cursor-cli"
    "dust"
    "eza"
    "fastfetch"
    "glow"
    "herdr"
    "hyperfine"
    "iperf"
    "jq"
    "just"
    "kubectl"
    "neovim"
    "opencode"
    "rex"
    "rsync"
    "starship"
    "sysbench"
    "talosctl"
    "television"
    "tmux"
    "yazi"
    "zoxide"
  ];
  isDarwin = system == "aarch64-darwin" || system == "x86_64-darwin";
  blueutilDirect = inspect [ { blueutil.enable = true; } ];
  programmingGroup = inspect [ { programming.enable = true; } ];
  serverToolsGroup = inspect [ { server-tools.enable = true; } ];
  golangCarvedOut = inspect [
    {
      programming.enable = true;
      golang.enable = false;
    }
  ];
  desktopGroup = inspect [ { desktop-applications.enable = true; } ];
  emacsAlone = inspect [ { emacs.enable = true; } ];
  emacsCarvedOut = inspect [
    {
      desktop-applications.enable = true;
      emacs.enable = false;
    }
  ];
  jankyOn = inspect [ { jankyborders.enable = true; } ];
  zshCarvedOut = inspect [
    {
      terminal.enable = true;
      zsh.enable = false;
    }
  ];
  zshIdle = inspect [ ];
  zshExplicit = inspect [ { zsh.enable = true; } ];
  gitAlone = inspect [ { git.enable = true; } ];
in
{
  probes.duplicateApp = duplicate.hm.activationPackage.drvPath;

  tests = {
    "terminal apps are declared in the terminal group" = builtins.all (
      app: terminalGroup.hm.config.dotfiles.appGroups.${app} or [ ] == [ "terminal" ]
    ) terminalApps;
    "terminal group enables every terminal app" = builtins.all (
      app: terminalGroup.isEnabled app
    ) terminalApps;
    "blueutil can be enabled on any platform" =
      blueutilDirect.evaluates
      && blueutilDirect.hm.config.home.packages != [ ]
      && (
        builtins.any (p: (p.pname or "") == "blueutil") blueutilDirect.hm.config.home.packages == isDarwin
      );

    "app enabled directly is enabled" = tmuxOnly.evaluates && tmuxOnly.isEnabled "tmux";
    "app not requested stays disabled" = nothing.evaluates && !(nothing.isEnabled "tmux");
    "group enables its apps" = terminalGroup.evaluates && terminalGroup.isEnabled "tmux";
    "undeclared option fails evaluation" = !undeclared.evaluates;

    "group enables a declared app" = alphaGroupOn.isEnabled "alpha";
    "declared app is off by default" = alphaIdle.evaluates && !(alphaIdle.isEnabled "alpha");
    "explicit false carves an app out of an enabled group" =
      alphaCarvedOut.evaluates && !(alphaCarvedOut.isEnabled "alpha");
    "explicit true works with no group on" = alphaExplicit.isEnabled "alpha";
    "multi-group app is on if its second group is on" = multiViaSecond.isEnabled "multi";
    "multi-group app is off when none of its groups is on" =
      multiNoGroup.evaluates && !(multiNoGroup.isEnabled "multi");
    "extra options merge next to enable" =
      withOptionsOn.isEnabled "withopts" && withOptionsOn.hm.config.withopts.flavour == "spicy";
    "darwin-only app is a no-op where the platform differs" =
      darwinOnlyOn.evaluates && darwinOnlyOn.hm.config.home.file ? darwin-only == isDarwin;
    "wrongly capitalised group fails evaluation" = !miscasedGroup.evaluates;
    "unknown group fails evaluation" = !unknownGroupApp.evaluates;
    "duplicate app name fails evaluation" = !duplicate.evaluates;

    "bat is enabled by the terminal group" = terminalGroup.isEnabled "bat";
    "bat can be carved out of the terminal group" =
      batCarvedOut.evaluates && !(batCarvedOut.isEnabled "bat");

    "git is enabled by the programming group" = programmingGroup.isEnabled "git";
    "git is enabled by the terminal group" = terminalGroup.isEnabled "git";
    "git can be enabled without its groups" =
      gitAlone.isEnabled "git" && !(gitAlone.isEnabled "tmux") && !(gitAlone.isEnabled "golang");
    "golang is enabled by the programming group" = programmingGroup.isEnabled "golang";
    "golang can be carved out of the programming group" =
      golangCarvedOut.evaluates && !(golangCarvedOut.isEnabled "golang");
    "helm is enabled by the server-tools group" = serverToolsGroup.isEnabled "helm";
    "emacs is enabled by the desktop-applications group" = desktopGroup.isEnabled "emacs";
    "emacs can be enabled on its own" = emacsAlone.isEnabled "emacs";
    "emacs can be carved out of the desktop-applications group" =
      emacsCarvedOut.evaluates && !(emacsCarvedOut.isEnabled "emacs");
    "obsidian is enabled by the desktop-applications group" = desktopGroup.isEnabled "obsidian";
    "jankyborders can be enabled on any platform" = jankyOn.isEnabled "jankyborders";
    "zsh is enabled by the terminal group" = terminalGroup.isEnabled "zsh";
    "zsh can be carved out of the terminal group" =
      zshCarvedOut.evaluates && !(zshCarvedOut.isEnabled "zsh");
    "zsh is off without the terminal group" = zshIdle.evaluates && !(zshIdle.isEnabled "zsh");
    "zsh can be enabled explicitly" = zshExplicit.isEnabled "zsh";
    "zsh settings keep their names and defaults" =
      zshExplicit.evaluates
      && !zshExplicit.hm.config.zsh.autoAttachToTmux
      && zshExplicit.hm.config.zsh.vaultPath == null
      && zshExplicit.hm.config.zsh.tmuxAttachSession == "default"
      && map (s: s.name) zshExplicit.hm.config.zsh.tmuxBootstrapSessions == [ "default" ];
  };
}
