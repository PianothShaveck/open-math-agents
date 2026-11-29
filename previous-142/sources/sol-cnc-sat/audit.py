import argparse
import json
from itertools import combinations
from pathlib import Path


def dimacs(path):
    rows = path.read_text().splitlines()
    p, cnf, nvars, nclauses = rows[0].split()
    result = []
    for row in rows[1:]:
        *lits, end = map(int, row.split())
        assert end == 0 and all(0 < abs(x) <= int(nvars) for x in lits)
        result.append(tuple(lits))
    assert (p,cnf,int(nclauses)) == ("p","cnf",len(result))
    return int(nvars), result


def verify(tag, pin):
    meta = json.loads(Path(tag+".json").read_text())
    n, k = meta["n"], meta["k"]
    nvars, clauses = dimacs(Path(tag+".cnf"))
    found = set(clauses)
    for a, e in combinations(range(1,n+1), 2):
        step, rem = divmod(e-a, 4)
        if rem == 0:
            ap = tuple(-(a+step*i) for i in range(5))
            assert ap in found
    v, *lits, end = Path(tag+".model").read_text().split()
    assert v == "v" and end == "0"
    model = set(map(int,lits))
    assert len(model) == nvars and {abs(x) for x in model} == set(range(1,nvars+1))
    assert all(any(x in model for x in clause) for clause in clauses)
    primary = {x for x in model if 0 < x <= n}
    assert len(primary) == k
    if meta.get("profile") is not None:
        assert [sum(x % 5 == r for x in primary) for r in range(5)] == meta["profile"]
    for a, e in combinations(sorted(primary), 2):
        step, rem = divmod(e-a, 4)
        assert rem != 0 or not all(a+step*i in primary for i in (1,2,3))
    for length, bound in meta["used_bounds"].items():
        length = int(length)
        for d in range(1, (n-1)//max(1,length-1)+1):
            for a in range(1, n-d*(length-1)+1):
                assert sum(a+d*i in primary for i in range(length)) <= bound
    if n % 2:
        mid = (n+1)//2
        pairs = [int(mid-r in primary)+int(mid+r in primary) for r in range(1,mid)]
        for key, value in (("mid", int(mid in primary)),
                           ("zexact", pairs.count(1)), ("empty", pairs.count(0))):
            assert meta[key] is None or meta[key] == value
        assert meta["zmax"] is None or pairs.count(1) <= meta["zmax"]
    if pin:
        with Path(tag+".pinned.cnf").open("w") as f:
            print(f"p cnf {nvars} {len(clauses)+n}", file=f)
            for cl in clauses:
                print(*cl,0,file=f)
            for i in range(1,n+1):
                print(i if i in primary else -i,0,file=f)
    print(f"{tag}: verified {k}-point 5-AP-free set, all affine upper bounds and every DIMACS clause")


parser = argparse.ArgumentParser()
parser.add_argument("tags", nargs="+")
parser.add_argument("--pin", action="store_true")
args = parser.parse_args()
for tag in args.tags:
    verify(tag, args.pin)
