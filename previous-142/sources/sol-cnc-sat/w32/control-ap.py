"""Add a genuine AP as unit clauses and write a direct RUP refutation."""
import sys
from pathlib import Path

source, target = map(Path, sys.argv[1:])
header, *body = source.read_bytes().splitlines(keepends=True)
p, fmt, variables, count = header.split()
assert (p, fmt, int(count)) == (b"p", b"cnf", len(body))
ap = range(1, 6)
ap_clause = " ".join(str(-x) for x in ap).encode() + b" 0\n"
assert body.count(ap_clause) == 1
ap_id = body.index(ap_clause) + 1
target.with_suffix(".cnf").write_bytes(
    f"p cnf {int(variables)} {len(body)+len(ap)}\n".encode()
    + b"".join(body)
    + b"".join(f"{x} 0\n".encode() for x in ap)
)
last_unit = len(body) + len(ap)
hints = " ".join(map(str, (*range(len(body)+1, last_unit+1), ap_id)))
target.with_suffix(".lrat").write_text(f"{last_unit+1} 0 {hints} 0\n")
print(f"{target}: pinned 5-AP {tuple(ap)}, blocked by clause {ap_id}")
