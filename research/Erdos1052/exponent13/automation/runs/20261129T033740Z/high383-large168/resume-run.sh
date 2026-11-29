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
python "$here/time_command.py" "$here/replay-resources.json" python "$project/replay.py" --target "$target" --mathlib-root "$formal" --object-audit
python "$here/tools/checkpoint.py" build --source "$sourcezip" --cache "$cache" --lean "$lean" --mathlib-root "$formal" --state "$project/replay-state" --report "$here/build-report.json"
date -u +%FT%T.%3NZ
