#!/usr/bin/env bash
set -euo pipefail
archive=$(realpath "$1")
here=$(cd "$(dirname "$0")" && pwd)
work=${WORKDIR:-$(mktemp -d)}
mkdir -p "$work/ancestor" "$work/objects"
echo "b5cf409218fa74ec6f5fc07f51e8f84ec89c0295c12e71cde9ea560db7c278e4  $archive" | sha256sum -c -
tar -xJf "$archive" -C "$work/ancestor"
REPLAY_DIR="$work/objects" bash "$work/ancestor/replay.sh"
in_env() {
 local plan=$1 c=$2 dst="$work/objects/$1"
 cp "$c" "$dst/$(basename "$c")"
 (cd "$dst" && LEAN_PATH="$dst:${LEAN_PATH:-}" lean -j1 -o "$(basename "$c" .lean).olean" "$(basename "$c")")
}
for c in "$here"/extras/{LowDependencies,Low48667,LowStrength,RegisteredFloor}.lean "$here"/{StrongAbsence,RawBoundary,RegisteredBoundary}.lean; do in_env odd-and-classes "$c"; done
for c in RawBoundary HighBoundary FinalHighContract; do in_env high-transfer "$here/$c.lean"; done
