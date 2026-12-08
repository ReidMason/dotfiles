# Apps declare their own Groups

The objective is a home-manager setup that is flexible to configure without being complex, with no repeated wiring. Hosts should be able to enable or disable any single App, or switch on a whole Group (e.g. all terminal Apps), and an App should be addable by creating one file.

We decided that each App declares which Groups it belongs to (a list drawn from a single static enum, so a typo or wrong capitalisation fails at eval time), rather than being placed in a Group by its folder. Folders become file organisation only. This lets one App sit in several Groups (git is both a terminal and a programming tool), and a cross-cutting Group acts as a profile, so no separate profile concept is needed.

Rules:

- An App is enabled if any of its Groups is enabled (OR). An explicit `<app>.enable` on a host always wins, so `git.enable = true` works with no Group on, and `tmux.enable = false` carves an App out of an enabled Group.
- Everything defaults to off; hosts opt in.
- Option names stay flat (`tmux.enable`, not `terminal.tmux.enable`) so enabling an App only needs its name. A uniqueness guard fails evaluation on duplicate App names.
- App files are auto-discovered; there is no registration list.
- An App may declare extra options in an `options` attribute next to `enable`.
- Options always exist on every platform; platform-specific config is gated with `mkIf`, so setting a darwin-only App on Linux is a no-op rather than an error.
- Apps bundle their own dependencies (always from `pkgs-unstable`, to avoid profile collisions) instead of declaring `requires`.

## Considered Options

- **Folder-defined Groups with per-Group import lists (previous setup):** forces one Group per App and repeats `mkModule` plumbing in every group `default.nix`.
- **Namespaced options (`terminal.tmux.enable`):** clearer ownership but you must know the Group to toggle an App, and renaming churns every host.
- **Explicit `requires` between Apps:** rejected for now; bundling is simpler and Nix surfaces package collisions.
