#!/usr/bin/env bash
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
: "${LEAN_BIN:?set LEAN_BIN to the absolute path of pinned Lean 4.33.1}"
: "${ODD_LEAN_PATH:?set ODD_LEAN_PATH to the original archive replay-objects and the pinned Mathlib LEAN_PATH, using absolute paths}"
out="${1:?pass a new output directory}"
mkdir -p "$out"
out="$(cd -- "$out" && pwd)"
[[ "$("$LEAN_BIN" --version)" == *'version 4.33.1,'* ]]
"$LEAN_BIN" --version > "$out/version.log"
cd "$src/src"
export LEAN_PATH="$out:$ODD_LEAN_PATH"
for mod in CompactSearch CompactDecode CompactWeights CompactPilot Audit; do
    printf '%s\n' "$LEAN_BIN -j1 -o $out/$mod.olean $mod.lean" >> "$out/commands.log"
    "$LEAN_BIN" -j1 -o "$out/$mod.olean" "$mod.lean" > "$out/$mod.log" 2>&1 || { cat "$out/$mod.log"; exit 1; }
done
python3 - "$out/Audit.log" <<'PY'
import re,sys
from pathlib import Path
text=Path(sys.argv[1]).read_text()
for theorem in ('Tree.check_sound','upper_sound','excludes_actual_row'):
    m=re.search(r"'OMA\.CompactOdd\."+re.escape(theorem)+r"' depends on axioms: \[([^\]]*)\]",text)
    if not m or not {ax.strip() for ax in m.group(1).split(',')} <= {'Classical.choice','propext','Quot.sound'}:
        raise SystemExit('Incomplete or unexpected axiom audit for '+theorem)
print(text,end='')
PY
