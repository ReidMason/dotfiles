{
  description = "System configuration using Nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    tmux-sessions.url = "github:ReidMason/tmux-sessions";
    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mattpocock-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };
    impeccable = {
      url = "github:pbakaus/impeccable";
      flake = false;
    };
    unslop-ui = {
      url = "github:heydamir/unslop";
      flake = false;
    };
    shadcn-ui = {
      url = "github:shadcn-ui/ui";
      flake = false;
    };
    wshobson-agents = {
      url = "github:wshobson/agents";
      flake = false;
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    nix-darwin = {
      url = "github:LnL7/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      tmux-sessions,
      nixos-wsl,
      ...
    }:
    let
      utils = import ./modules/utils;
      inherit (nixpkgs.lib) listToAttrs nameValuePair;

      home-config-builder = { host, system }: utils.home-config-builder { inherit inputs host system; };
      nix-config-builder =
        {
          host,
          system,
          specialArgs ? { },
        }:
        utils.nix-config-builder {
          inherit
            inputs
            host
            system
            specialArgs
            ;
        };
      darwin-config-builder =
        { host, system }: utils.darwin-config-builder { inherit inputs host system; };

      # Flake attribute name → { system, host ? name, specialArgs ? {} }. One row per machine for both NixOS and home-manager.
      linuxHosts = [
        {
          name = "vera";
          system = "x86_64-linux";
        }
        {
          name = "desktop-vm";
          system = "x86_64-linux";
        }
        {
          name = "work-laptop";
          system = "x86_64-linux";
          specialArgs = {
            nixosWsl = inputs.nixos-wsl;
          };
        }
      ];

      homeHosts = [
        {
          name = "macos";
          system = "aarch64-darwin";
        }
      ]
      ++ linuxHosts;
    in
    {
      lib.fixtureHost = listToAttrs (
        map (system: nameValuePair system (import ./tests/fixture-host.nix { inherit inputs system; })) [
          "aarch64-darwin"
          "x86_64-linux"
          "aarch64-linux"
        ]
      );

      darwinConfigurations = {
        macos = darwin-config-builder {
          system = "aarch64-darwin";
          host = "macos";
        };
      };

      nixosConfigurations = listToAttrs (
        map (
          m:
          nameValuePair m.name (nix-config-builder {
            host = m.host or m.name;
            inherit (m) system;
            specialArgs = m.specialArgs or { };
          })
        ) linuxHosts
      );

      homeConfigurations = listToAttrs (
        map (
          m:
          nameValuePair m.name (home-config-builder {
            host = m.host or m.name;
            inherit (m) system;
          })
        ) homeHosts
      );
    };
}
