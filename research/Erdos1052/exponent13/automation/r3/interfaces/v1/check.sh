#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
workspace="$(cd "$here/../../.." && pwd)"
export PATH="$workspace/.oma/resume/lean-4.33.1-linux/bin:$PATH"
formal="$workspace/.oma/resume/formal-conjectures"
tailpath="$(cd "$formal" && lake env printenv LEAN_PATH)"
IFS=: read -ra old <<< "$tailpath"; dirs=()
for dir in "${old[@]}"; do [[ "$dir" = /* ]] || dir="$formal/$dir"; dirs+=("$dir"); done
base="$workspace/.oma/current-check"
export LEAN_PATH="$here:$base/automation-resume/fork-cold-hz8b6p/proof/project/replay-state/objects:$base/high-even-support:$base/automation-resume/follow-smoke/replay-state/objects:$base/high-even-support/sharp281:$base/high-even-support/sharp383:$base/fermat-floors:$base/outer-cases/sharp383:$base/even20:$base/leaf-arithmetic:$base/r281/coverage:$base/r281/state:$base/anchor-prime:$workspace/.oma/resume/ancestors:$workspace/.oma/forced-branches:$workspace/.oma/count:$workspace/.oma/count/roots:$workspace/.oma/resume/witnessfinal:$workspace/.oma/count/overlap:$(cat "$base/outer-cases/paths"):$(IFS=:; echo "${dirs[*]}")"
r3="$base/join-v1/r3"
export LEAN_PATH="$here:$base/../full-coverage/high-bridge-audit:$r3:$base/join-v1:$base/outer-cases:$base/intervals/branch:$base/intervals:$base/r383:$base/concrete-support:$workspace/.oma/count/roots:$LEAN_PATH"
cd "$here"
exec lean -j1 -o "$1.olean" "$1.lean"
