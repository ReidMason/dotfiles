#!/usr/bin/env bash
# Evaluates fixture Hosts and asserts App enablement. Usage: tests/run.sh
set -euo pipefail
cd "$(dirname "$0")/.."
system=$(nix eval --impure --raw --expr builtins.currentSystem)
results=$(nix eval --json ".#lib.fixtureHostTests.${system}")
echo "$results" | jq -r 'to_entries[] | (if .value then "PASS " else "FAIL " end) + .key'
echo "$results" | jq -e 'all(.[]; .)' >/dev/null
