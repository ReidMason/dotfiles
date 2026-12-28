# Dotfiles

A collection of all my configs.\
Most of these are using the nix package manager.

## Usage

Most of the configs are managed by home-manager so start by setting up the system packages.

```bash
sudo nixos-rebuild switch --flake PATH_TO_FLAKE

# Examples
sudo nixos-rebuild switch --flake ./flakes/darwin
sudo nixos-rebuild switch --flake ./flakes/darwin#user
```

Then you can set up the user packages with home-manager.

```bash
home-manager switch --flake PATH_TO_FLAKE

# Examples
home-manager switch --flake ./flakes/darwin
home-manager switch --flake ./flakes/darwin#user
```

## Apps, Groups and Hosts

An **App** is one toggleable unit of config (tmux, git, ...). A **Group** is a named set of Apps. A **Host** (`hosts/<name>/home.nix`) chooses what is enabled. See `GLOSSARY.md` and `docs/adr/0001-apps-declare-their-groups.md`.

### Configuring a Host

Everything is off by default. Switch on a Group, a single App, or both; an explicit App setting always wins.

```nix
terminal.enable = true; # every App in the terminal Group
git.enable = true;      # one App, no Group needed
tmux.enable = false;    # carve an App out of an enabled Group
```

### Adding an App

Create one file under `modules/home-manager/apps/` (the subfolder is only for organisation). It is auto-discovered, so there is nothing to register.

```nix
{ pkgs-unstable, ... }:
{
  name = "bat";                  # option name, must be unique: bat.enable
  label = "Bat";
  groups = [ "terminal" ];       # zero or more Groups
  options = { };                 # optional extra options
  config = {
    home.packages = [ pkgs-unstable.bat ];
  };
}
```

Use `pkgs-unstable` for packages, and gate platform-specific config with `lib.mkIf` so the App is a no-op elsewhere.

### Adding a Group

Add its name to `groups` in `modules/home-manager/app-lib.nix`. That creates `<group>.enable`. Then list it in the `groups` of any App that belongs to it. An unknown or mistyped Group fails evaluation.

### Checks

```bash
tests/run.sh                     # fixture Host tests
tests/eval-all-hosts.sh          # every homeConfiguration evaluates
tests/macos-baseline.sh compare  # macOS build vs captured baseline
```

## Updating

If you aren't getting an old version of an application you probably need to update the flake.\
Just cd into the flakes directory and run the following command.

```bash
nix flake update
```

## Clean up old packages

```bash
nix-collect-garbage -d
```

You can then update your packages with the usual command.

### Useful nix utils

- [Home manager options](https://nix-community.github.io/home-manager/options.xhtml) - A list of all the options available in home manager for programs
- [Nixos search](https://search.nixos.org/packages) - A search engine for nix packages
- [MyNixos](https://search.nixos.org/packages) - A search engine that displays lots of useful options for nix packages

# Keybindings

Which modifier belongs to which domain. Inside → outside.

---

## Neovim

| Modifier         | Use                                      |
| ---------------- | ---------------------------------------- |
| `Space`          | Leader (telescope, LSP, oil, …)          |
| `Shift` + `hjkl` | Harpoon files                            |
| `Ctrl` + `hjkl`  | Pane nav — owned by tmux, passed through |

---

## tmux

| Modifier                  | Use          |
| ------------------------- | ------------ |
| `Ctrl` + `hjkl`           | Pane nav     |
| `Ctrl` + `arrow keys`     | Resize panes |
| `Ctrl` + `Shift` + `hjkl` | Window 1–4   |

---

## macOS (Aerospace)

| Modifier                 | Use                      |
| ------------------------ | ------------------------ |
| `Alt` + `hjkl`           | Focus window             |
| `Alt` + `Shift` + `hjkl` | Move window              |
| `Alt` + `Tab`            | Workspace back-and-forth |
| Corne Raise + `1–9`      | Workspaces (infrequent)  |

---

## Linux desktop (Hyprland)

| Modifier                       | Use                               |
| ------------------------------ | --------------------------------- |
| `Alt` + `hjkl`                 | Focus window                      |
| `Alt` + `Shift` + `hjkl`       | Move window                       |
| `Alt` + `-` / `=`              | Narrower / wider column           |
| `Alt` + `,` / `.`              | Stack into / out of a column      |
| `Alt` + `F`                    | Fullscreen                        |
| `Alt` + `Shift` + `F`          | Toggle floating                   |
| `Alt` + `yuiop`                | Workspace 1–5                     |
| `Alt` + `Shift` + `yuiop`      | Move window to workspace 1–5      |
| `Alt` + `Tab`                  | Workspace back-and-forth          |
| `Alt` + `Shift` + `Tab`        | Move workspace to next monitor    |
| `Alt` + `Return` / `Space`     | Ghostty / launcher                |
| `Alt` + `B` / `Q`              | Zen / close window                |
| `Alt` + `S` / `V`              | Control centre / clipboard        |
| `Alt` + `Shift` + `S`          | Screenshot a region               |
| `Alt` + `Escape`               | Lock                              |
| `Alt` + `Shift` + `Escape`     | Log out                           |
