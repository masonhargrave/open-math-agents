#!/usr/bin/env bash
set -eu -o pipefail
set -x
here=$(cd "$(dirname "$0")" && pwd)
workspace=$(cd "$here/../../.." && pwd)
export PATH="$workspace/.oma/resume/lean-4.33.1-linux/bin:$PATH"
formal="$workspace/.oma/resume/formal-conjectures"
sourcezip="$workspace/.oma/current-check/automation-resume/pass-383-sbAkHN/proof/fork/high-even/sources.zip"
cache="$here/cache"
project="$here/project"
lean="$workspace/.oma/resume/lean-4.33.1-linux/bin/lean"
target=EvenW383091C03
test "$(git hash-object "$sourcezip")" = 275cf6169d767db238017a52a3068948313af2fc
mkdir -p "$cache" "$project"
cp --reflink=auto "$here/../high-bridge-audit/primary/index.json" "$cache/index.json"
test "$(git hash-object "$cache/index.json")" = c28530fd76c9b08339ac53eae933836170c3abfa
cp -al "$here/../high-bridge-audit/primary/blobs" "$cache/blobs"
python -m zipfile -e "$sourcezip" "$project"
python "$project/audit.py"
python "$here/tools/checkpoint.py" restore --source "$sourcezip" --cache "$cache" --lean "$lean" --mathlib-root "$formal" --destination "$project" --target "$target"
python "$project/replay.py" --target "$target" --mathlib-root "$formal" --object-audit
python "$here/tools/checkpoint.py" build --source "$sourcezip" --cache "$cache" --lean "$lean" --mathlib-root "$formal" --state "$project/replay-state" --report "$here/build-report.json"
