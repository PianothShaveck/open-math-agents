"""Rebuild each banded root and check its declared bound dependencies."""
import argparse
import csv
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from encode import build, upper_table

known = {5: 4}
with Path("w25/sweep.tsv").open() as rows:
    for row in csv.DictReader(rows, delimiter="\t"):
        assert row["solver_exit"] == "20" and row["check_exit"] == "0"
        n, cap, k = (int(row[key]) for key in ("n", "upper", "k"))
        assert cap + 1 == k
        metadata = json.loads(Path(f"w25/sweep-{n}-{k}.json").read_text())
        for length, bound in metadata["used_bounds"].items():
            assert int(length) < n and known[int(length)] <= bound
        known[n] = cap

proof_roots = [
    "chain/n23", "chain/n48", "chain/n50", "chain/n53", "chain/n75", "chain/n100",
    "chain/n101", "boot/n102", "boot/n103", "boot/strong104", "w25/proved105",
]
chain_evidence = Path("w25/chain-check.log").read_text()
assert chain_evidence.count("exit=0") == 9
for tag in proof_roots[:9]:
    assert any(line.startswith(tag + ".cnf ") and "check=true" in line
               for line in chain_evidence.splitlines())
assert "boot/strong104.cnf: verified UNSAT using 7 disjoint covering cubes" in (
    Path("w25/refined/check-104.log").read_text())
assert "check=true" in Path("w25/proved105-check.log").read_text()
benchmark_roots = [
    "w25/bal117", "w25/alt117", "w25/band104",
    "w25/next106", "w25/next107", "w25/next108", "w25/n100-64"
]
for tag in (*proof_roots, *benchmark_roots):
    metadata = json.loads(Path(tag + ".json").read_text())
    n, k = metadata["n"], metadata["k"]
    deps = metadata.pop("used_bounds")
    assert not metadata["published"] and not metadata.get("maximal_z1", False)
    assert not metadata.get("residue_sym") and not metadata["witness"]
    prior = {length: cap for length, cap in known.items() if length < n}
    table = upper_table(n, prior)
    for length, bound in deps.items():
        assert int(length) < n and table[int(length)] <= bound, (tag, length, bound)
    metadata.setdefault("maximal_z1", False)
    metadata.setdefault("profile", None)
    metadata["tag"] = "w25/replayed"
    build(argparse.Namespace(**metadata))
    assert Path("w25/replayed.cnf").read_bytes() == Path(tag + ".cnf").read_bytes(), tag
    print(f"{tag}: byte-identical CNF; verified dependencies {deps}")
    if tag in proof_roots:
        known[n] = min(known.get(n, n), k-1)
