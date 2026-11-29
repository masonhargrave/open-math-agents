#!/usr/bin/env bash
set -eu -o pipefail
PS4='+[$(date -u +%FT%T.%3NZ)] '
set -x
here=$(cd "$(dirname "$0")" && pwd)
workspace=$(cd "$here/../../.." && pwd)
export PATH="$workspace/.oma/resume/lean-4.33.1-linux/bin:$PATH"
formal="$workspace/.oma/resume/formal-conjectures"
sourcezip="$workspace/.oma/current-check/automation-resume/pass-383-sbAkHN/proof/fork/high-even/sources.zip"
cache="$here/cache"
project="$here/project"
lean="$workspace/.oma/resume/lean-4.33.1-linux/bin/lean"
target=EvenSharp383Large168
test "$(git hash-object "$sourcezip")" = 275cf6169d767db238017a52a3068948313af2fc
mkdir -p "$cache" "$project"
cp --reflink=auto "$here/../high383-v2/cache/index.json" "$cache/index.json"
test "$(git hash-object "$cache/index.json")" = e640ab569962b2fcd0952b511193c9b36917d41c
cp -al "$here/../high383-v2/cache/blobs" "$cache/blobs"
python -m zipfile -e "$sourcezip" "$project"
mkdir -p "$project/replay-state"
for x in objects stamps logs; do cp -al "$here/../high383-v2/project/replay-state/$x" "$project/replay-state/$x"; done
python "$project/audit.py"
python "$here/tools/checkpoint.py" restore --source "$sourcezip" --cache "$cache" --lean "$lean" --mathlib-root "$formal" --destination "$project" --target "$target"
python "$here/time_command.py" "$here/replay-resources.json" python "$project/replay.py" --target "$target" --mathlib-root "$formal" --object-audit
python "$here/tools/checkpoint.py" build --source "$sourcezip" --cache "$cache" --lean "$lean" --mathlib-root "$formal" --state "$project/replay-state" --report "$here/build-report.json"
date -u +%FT%T.%3NZ
