#!/usr/bin/env bash
# Source from the tap root to populate the formulae array.
shopt -s nullglob
formulae=()
for f in Formula/*.rb; do
  formulae+=("seankoji-com/tap/$(basename "$f" .rb)")
done
if [ ${#formulae[@]} -eq 0 ]; then
  echo "No formulae found in Formula/"
  exit 1
fi
