"""Verify bounds, encoder provenance, and exact DIMACS clause order."""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import re
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from encode import build, upper_table


def recorded_bound(tag, log):
    tag = Path(tag)
    spec = json.loads(tag.with_suffix(".json").read_text())
    lines = Path(log).read_text().splitlines()
    root = tag.with_suffix(".cnf").as_posix()
    assert any(line.startswith(root + " ") and "check=true" in line for line in lines), tag
    return spec["n"], spec["k"] - 1


def replayed_bound(length):
    directory = Path(f"w32/n{length}")
    final = directory / "final-check.log"
    if length == 109 and not final.is_file():
        one_step = (directory / "one-step-check.log").read_text()
        witness = (directory / "witness-lean.log").read_text()
        axioms = "[propext, Classical.choice, Quot.sound]"
        assert f"'Erdos142W32.exact_109_of_upper_108' depends on axioms: {axioms}" in one_step.splitlines()
        assert f"'Erdos142W32.offline_lower_109' depends on axioms: {axioms}" in witness.splitlines()
        assert one_step.endswith("exit=0\n") and witness.endswith("exit=0\n")
        return 66
    log = final.read_text()
    spec = json.loads((directory / "root.json").read_text())
    pattern = rf"(?m)^{re.escape(str(directory))}/(?:refined/)?root\.cnf: verified UNSAT using \d+ disjoint covering cubes$"
    assert re.search(pattern, log) and log.endswith("exit=0\n"), directory
    target = 66 if length <= 109 else 67
    assert (spec["n"], spec["k"], spec["published"]) == (length, target, False), directory
    return target - 1


def bounds_before(n):
    known = {}
    with Path("w25/sweep.tsv").open() as rows:
        for row in csv.DictReader(rows, delimiter="\t"):
            length, cap, target = (int(row[k]) for k in ("n", "upper", "k"))
            assert (row["solver_exit"], row["check_exit"], target) == ("20", "0", cap+1)
            assert "check=true" in row["check_output"]
            known[length] = cap
    for tag in ("chain/n23", "chain/n48", "chain/n50", "chain/n53", "chain/n75",
                "chain/n100", "chain/n101", "boot/n102", "boot/n103"):
        length, bound = recorded_bound(tag, "w25/chain-check.log")
        known[length] = min(known.get(length, length), bound)
    log_104 = Path("w25/refined/check-104.log").read_text()
    assert "boot/strong104.cnf: verified UNSAT using 7 disjoint covering cubes" in log_104
    assert log_104.endswith("exit=0\n")
    known[104] = 64
    if n > 105:
        length, bound = recorded_bound("w25/proved105", "w25/proved105-check.log")
        assert (length, bound) == (105, 65)
        known[length] = bound
    for length in range(106, n):
        if length == 109:
            assert known[108] == 65
        known[length] = replayed_bound(length)
    return {length: cap for length, cap in known.items() if length < n}


def cnf(path):
    header, *clauses = path.read_bytes().splitlines(keepends=True)
    p, fmt, variables, count = header.split()
    assert (p, fmt, int(count)) == (b"p", b"cnf", len(clauses))
    return int(variables), clauses


def serialize(variables, clauses):
    return f"p cnf {variables} {len(clauses)}\n".encode() + b"".join(clauses)


def lits(values):
    return (" ".join(map(str, (*values, 0))) + "\n").encode()


def verified(path, expected):
    actual = path.read_bytes()
    assert actual == expected, f"{path}: CNF differs byte for byte"
    print(f"{path}: byte-identical; sha256={hashlib.sha256(actual).hexdigest()}")


def root_provenance(tag, pin=None):
    record = json.loads(tag.with_suffix(".json").read_text())
    n, k = record["n"], record["k"]
    allowed = upper_table(n, bounds_before(n))
    dependencies = record.pop("used_bounds")
    for length, cap in dependencies.items():
        assert int(length) < n and allowed[int(length)] <= cap, (tag, length, cap)
    assert record["published"] is False
    assert not any(record.get(name) for name in ("maximal_z1", "residue_sym", "profile"))
    with tempfile.TemporaryDirectory(dir="w32") as directory:
        copy = Path(directory)/"regenerated"
        record["tag"] = str(copy)
        build(argparse.Namespace(**record))
        rebuilt = json.loads(copy.with_suffix(".json").read_text())
        assert rebuilt["used_bounds"] == dependencies
        verified(tag.with_suffix(".cnf"), copy.with_suffix(".cnf").read_bytes())
        if pin:
            verified(tag.with_suffix(".model"), copy.with_suffix(".model").read_bytes())
    variables, clauses = cnf(tag.with_suffix(".cnf"))
    expected_aps = [
        lits(tuple(-(a + i*d) for i in range(5)))
        for a in range(1, n+1) for d in range(1, (n-a)//4+1)
    ]
    assert clauses[:len(expected_aps)] == expected_aps
    print(f"{tag}: checked k={k}, all {len(expected_aps)} initial 5-AP clauses, "
          f"and {len(dependencies)} previously verified affine bounds; published=false")
    return variables, clauses


def cube_provenance(directory):
    variables, clauses = cnf(directory/"root.cnf")
    cubes = []
    for row in (directory/"cubes.units").read_text().splitlines():
        *cube, end = map(int, row.split())
        assert end == 0 and all(0 < abs(x) <= variables for x in cube)
        assert len(cube) == len(set(map(abs, cube)))
        cubes.append(cube)
    assert cubes
    verified(directory/"cover.cnf",
             serialize(variables, [lits(tuple(-x for x in cube)) for cube in cubes]))
    for i, cube in enumerate(cubes):
        units = [lits((x,)) for x in cube]
        verified(directory/f"cube-{i}.cnf", serialize(variables, clauses+units))
    # A completion of the omitted branch satisfies every other blocker.
    assignment = {abs(x): x > 0 for x in cubes[-1]}
    assert all(any(assignment.get(abs(x)) == (x < 0) for x in cube) for cube in cubes[:-1])
    print(f"{directory}: independently exhibited an assignment in the omitted cube")


def control_provenance(directory):
    tag = directory/"positive"
    variables, clauses = root_provenance(tag, pin=True)
    meta = json.loads(tag.with_suffix(".json").read_text())
    _, *model, zero = tag.with_suffix(".model").read_text().split()
    assert zero == "0"
    primaries = [lits((int(x),)) for x in model if abs(int(x)) <= meta["n"]]
    verified(directory/"positive.pinned.cnf", serialize(variables, clauses+primaries))
    verified(directory/"ap-negative.cnf", serialize(variables, clauses+[lits((x,)) for x in range(1,6)]))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("root", type=Path, nargs="?")
    parser.add_argument("--bounds-before", type=int)
    parser.add_argument("--cubes", action="store_true")
    parser.add_argument("--controls", action="store_true")
    parser.add_argument("--cube-dir", type=Path)
    args = parser.parse_args()
    if args.bounds_before is not None:
        bounds = bounds_before(args.bounds_before)
        print("Verified predecessor bounds:", {n: cap for n, cap in bounds.items() if n >= 105})
        return
    if args.root is None:
        parser.error("provide a root tag or --bounds-before N")
    root_provenance(args.root)
    if args.cubes:
        directory = args.cube_dir or args.root.parent
        if directory != args.root.parent:
            verified(directory/"root.cnf", args.root.with_suffix(".cnf").read_bytes())
        cube_provenance(directory)
    if args.controls:
        control_provenance(args.root.parent)


if __name__ == "__main__":
    main()
