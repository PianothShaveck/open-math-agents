#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
cd -- "$here"

bash lean_one.sh --version > version.log 2>&1
cat version.log

compile() {
  local module=$1 log=$2
  printf "\n[%s]\n" "$module"
  if ! bash lean_one.sh -o "$module.olean" "$module.lean" > "$log" 2>&1; then
    cat "$log"
    return 1
  fi
  cat "$log"
}

compile AsymptoticBounds affine-block.log
compile WaveThreeGrid grid.log
compile WaveThreeTerminal terminal.log
compile WaveThreeOuter outer.log
compile WaveThreeWideTable wide-table-lean.log
compile WaveThreeWide wide.log
compile WaveThreeNarrow narrow.log
compile QuadraticSeven QuadraticSeven.log
compile QuadraticEight QuadraticEight.log
compile QuadraticEightRefined QuadraticEightRefined.log
compile WaveThreeSheets sheets.log
compile WaveThreeExplicit explicit.log
compile WaveThreeBounds bounds.log
compile CubicLift7_48 CubicLift7_48.log
