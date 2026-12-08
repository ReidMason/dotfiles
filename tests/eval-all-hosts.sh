#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
status=0
for host in $(nix eval --json .#homeConfigurations --apply builtins.attrNames | jq -r '.[]'); do
  if nix eval --raw ".#homeConfigurations.${host}.activationPackage.drvPath" >/dev/null 2>/tmp/eval-all-hosts.err; then
    echo "PASS $host"
  else
    echo "FAIL $host"
    cat /tmp/eval-all-hosts.err >&2
    status=1
  fi
done
exit $status
