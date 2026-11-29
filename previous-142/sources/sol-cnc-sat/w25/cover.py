"""Turn the absence of all cubes into a CNF for the coverage LRAT."""
from pathlib import Path
import sys

root, units, output = map(Path, sys.argv[1:])
with root.open() as f:
    p, cnf, nvars, _ = f.readline().split()
assert (p, cnf) == ("p", "cnf")
cubes = []
for line in units.read_text().splitlines():
    if not line.strip():
        continue
    *literals, end = map(int, line.split())
    assert end == 0
    assert all(0 < abs(x) <= int(nvars) for x in literals)
    assert len(set(map(abs, literals))) == len(literals)
    cubes.append(literals)
with output.open("w") as f:
    print(f"p cnf {nvars} {len(cubes)}", file=f)
    for cube in cubes:
        print(*(-x for x in cube), 0, file=f)
