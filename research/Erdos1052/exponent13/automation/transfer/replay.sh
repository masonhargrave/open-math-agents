#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
: "${MATHLIB_PROJECT:?set MATHLIB_PROJECT to the pinned project with its Mathlib cache}"
project=$(cd "$MATHLIB_PROJECT" && pwd)
bin=$(cd "$project" && lake env which lean)
paths=$(cd "$project" && lake env printenv LEAN_PATH)
[[ "$("$bin" --version)" == *'version 4.33.1,'* ]]
out=${1:?supply a new directory for replay objects and logs}
mkdir -p "$out"
out=$(cd "$out" && pwd)
entries=()
IFS=: read -ra dirs <<< "$paths"
for dir in "${dirs[@]}"; do [[ "$dir" = /* ]] || dir="$project/$dir"; entries+=("$dir"); done
export LEAN_PATH="$out:$(IFS=:; echo "${entries[*]}")"
cd "$src"
for mod in UnitaryBalance PrimePowerTransfer AuditTransfer; do
  "$bin" -j1 -o "$out/$mod.olean" "$mod.lean" > "$out/$mod.log" 2>&1 || { cat "$out/$mod.log"; exit 1; }
done
cat "$out/AuditTransfer.log"
