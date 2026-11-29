#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
: "${MATHLIB_ROOT:?Pass the repository's pinned formal-conjectures Lake project}"
out="${1:?Supply an empty directory for replay objects and logs}"
mkdir -p "$out"
out="$(cd "$out" && pwd)"
[[ -z "$(ls -A "$out")" ]] || { echo "Choose an empty replay directory"; exit 2; }
cd "$MATHLIB_ROOT"
lean="$(lake env which lean)"
"$lean" --version | tee "$out/lean-version.log"
[[ "$(cat "$out/lean-version.log")" == *'version 4.33.1,'* ]]
base="$(lake env printenv LEAN_PATH)"
IFS=: read -ra components <<< "$base"
paths="$out"
for dir in "${components[@]}"; do
  [[ "$dir" == /* ]] || dir="$PWD/$dir"
  paths="$paths:$dir"
done
export LEAN_PATH="$paths"
cd "$here"
for module in CutBoundary Obstruction; do
  printf '%s\n' "$lean -j1 -o $out/$module.olean $module.lean" >> "$out/commands.log"
  "$lean" -j1 -o "$out/$module.olean" "$module.lean" > "$out/$module.log" 2>&1 || { cat "$out/$module.log"; exit 1; }
  cat "$out/$module.log"
  [[ -s "$out/$module.olean" ]]
  if grep -E 'sorryAx|error:' "$out/$module.log"; then exit 1; fi
done
