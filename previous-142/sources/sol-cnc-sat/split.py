import itertools
import sys
from pathlib import Path


tag, prefix, cube_file = sys.argv[1:]
clauses = Path(tag + ".cnf").read_text().splitlines()
kind, fmt, variables, count = clauses[0].split()
assert (kind, fmt, int(count)) == ("p", "cnf", len(clauses)-1)
cubes = []
for line in Path(cube_file).read_text().splitlines():
    *cube, end = map(int, line.split())
    assert end == 0 and all(cube) and len(set(map(abs, cube))) == len(cube)
    cubes.append(tuple(cube))
support = sorted({abs(x) for cube in cubes for x in cube})
for bits in itertools.product((-1, 1), repeat=len(support)):
    assignment = dict(zip(support, bits))
    assert sum(all(assignment[abs(x)] == (1 if x > 0 else -1) for x in cube)
               for cube in cubes) == 1
for i, cube in enumerate(cubes):
    path = Path(f"{prefix}-{i}.cnf")
    with path.open("w") as f:
        print(f"p cnf {variables} {int(count)+len(cube)}", file=f)
        print(*clauses[1:], sep="\n", file=f)
        for x in cube:
            print(x, 0, file=f)
print(f"{prefix}: verified disjoint, exhaustive coverage by {len(cubes)} cubes")
