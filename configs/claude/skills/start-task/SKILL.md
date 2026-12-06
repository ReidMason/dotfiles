---
name: start-task
description: Start a new feature task safely. Checks the stable checkout is on its source branch and clean, then creates the feature branch and worktree. Use when the user says "start", "begin" or "new task" for a feature or issue.
---

# Start task

Run from the stable checkout. Stop at the first failed check, report it, and don't fix it.

## Checks

1. `git branch --show-current` is the source branch (`main` or `master` unless the user names another). If not, stop.
2. `git status --porcelain` shows no changes, ignoring `.env*` files. Tracked or untracked changes to anything else mean stop and list them.
3. `git fetch`, then the branch isn't behind `origin/<source>`. If behind pull it.
4. The task name or issue is clear. If not, ask.

## Create

1. Branch name: `feat/<issue>-<slug>`, or `fix/` for bugs.
2. `git worktree add <path> -b <branch> origin/<source>`.
3. Do all further work in the worktree, never the stable checkout.

## Handover
1. When the work is done push the work and create a PR
2. If the work was done from an issue make sure the PR closes all relevant issues (including parents)
3. Provide the command to `git checkout` the worktree for local testing
