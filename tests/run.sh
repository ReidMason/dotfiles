#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
system=$(nix eval --impure --raw --expr builtins.currentSystem)
results=$(nix eval --json ".#lib.fixtureHost.${system}.tests")
echo "$results" | jq -r 'to_entries[] | (if .value then "PASS " else "FAIL " end) + .key'
status=0
echo "$results" | jq -e 'all(.[]; .)' >/dev/null || status=1
duplicate_out=$(nix eval --raw ".#lib.fixtureHost.${system}.probes.duplicateApp" 2>&1 || true)
if grep -q 'app alpha is declared more than once' <<<"$duplicate_out"; then
  echo "PASS duplicate app name failure names the app"
else
  echo "FAIL duplicate app name failure names the app"
  status=1
fi
exit $status
