#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
ws=$(cd "$here/../../.." && pwd)
src="$ws/.oma/full-coverage/high383-large168/project/replay-state/objects"
export LEAN_PATH="$here:$src:$(cat "$ws/.oma/current-check/outer-cases/paths")"
cd "$here"
exec "$ws/.oma/resume/lean-4.33.1-linux/bin/lean" -j1 -o "$1.olean" "$1.lean"
