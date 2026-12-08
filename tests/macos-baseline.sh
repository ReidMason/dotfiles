#!/usr/bin/env bash
# Usage: tests/macos-baseline.sh capture|compare
# capture: build the macos Host and record it as the baseline (run on pre-refactor code).
# compare: build the macos Host now and diff against the baseline; exit non-zero on differences.
set -euo pipefail
cd "$(dirname "$0")/.."
store=${BASELINE_DIR:-$HOME/.cache/dotfiles-baseline}
attr=.#homeConfigurations.macos.activationPackage
mkdir -p "$store"

case "${1:-}" in
capture)
  nix build "$attr" -o "$store/macos-before"
  nix path-info -r "$store/macos-before" | sort >"$store/macos-before.closure"
  ln -sfn "$store/macos-before" /tmp/macos-before
  cp "$store/macos-before.closure" /tmp/macos-before.closure
  echo "baseline: $store/macos-before (also /tmp/macos-before)"
  ;;
compare)
  nix build "$attr" -o "$store/macos-after"
  status=0
  nix store diff-closures "$store/macos-before" "$store/macos-after" | tee /tmp/macos-diff-closures.txt
  [ -s /tmp/macos-diff-closures.txt ] && status=1
  norm=$(mktemp -d)
  trap 'rm -rf "$norm"' EXIT
  for side in before after; do
    cp -rL "$store/macos-$side/home-files" "$norm/$side"
    chmod -R u+w "$norm/$side"
    grep -rlI /nix/store "$norm/$side" | xargs -r sed -i.bak -E 's#/nix/store/[a-z0-9]{32}-#/nix/store/HASH-#g' || true
    find "$norm/$side" -name '*.bak' -delete
  done
  diff -r "$norm/before" "$norm/after" || status=1
  diff <(nix path-info -r "$store/macos-after" | sort) "$store/macos-before.closure" >/tmp/macos-closure-paths.diff || echo "info: raw closure paths differ (see /tmp/macos-closure-paths.diff)"
  [ $status -eq 0 ] && echo "no differences" || echo "DIFFERENCES FOUND"
  exit $status
  ;;
*)
  echo "usage: $0 capture|compare" >&2
  exit 2
  ;;
esac
