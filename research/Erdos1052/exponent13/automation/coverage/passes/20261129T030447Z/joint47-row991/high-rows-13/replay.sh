#!/usr/bin/env bash
set -eu
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../../.." && pwd)
bin="$root/.oma/resume/lean-4.33.1-linux/bin"
cache="$root/.oma/current-check/present/joint-odd/portable-clean-test/replay-state/objects"
packages="$root/.oma/resume/formal-conjectures/.lake/packages"
mathlib=$(python3 -c 'from pathlib import Path; import sys; print(":".join(map(str,Path(sys.argv[1]).glob("*/.lake/build/lib/lean"))))' "$packages")
export LEAN_PATH="$here:$cache:$mathlib"
cd "$here"
module="$1"
time -p "$bin/lean" -j1 -o "$module.olean" "$module.lean"
