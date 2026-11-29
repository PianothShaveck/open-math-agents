#!/bin/bash
set -eu
for name; do
    (ulimit -v 205000; bash control.sh "$name")
    echo "$name pinned solver_exit=10"
    python3 -B - "$name" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1] + ".cnf")
header, rest = p.read_text().split("\n", 1)
prefix, count = header.rsplit(" ", 1)
Path(sys.argv[1] + "-ap.cnf").write_text(
    f"{prefix} {int(count)+5}\n" + rest + "".join(f"{i} 0\n" for i in range(1, 6)))
PY
    bash w25/solve.sh 10 "$name-ap"
    grep -E '^s |^exit=' "$name-ap.log"
    grep -qx 'exit=20' "$name-ap.log"
    bash w25/check-one.sh "$name-ap.cnf" "$name-ap.lrat"
    status=0
    bash w25/check-one.sh "$name.cnf" "$name-ap.lrat" || status=$?
    test "$status" = 1
done
