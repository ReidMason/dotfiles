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
  diff -r "$store/macos-before/home-files" "$store/macos-after/home-files" || status=1
  diff <(nix path-info -r "$store/macos-after" | sort) "$store/macos-before.closure" || status=1
  [ $status -eq 0 ] && echo "no differences" || echo "DIFFERENCES FOUND"
  exit $status
  ;;
*)
  echo "usage: $0 capture|compare" >&2
  exit 2
  ;;
esac
