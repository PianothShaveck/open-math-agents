"""Check that completed runs cover every order-15 band assignment."""
from collections import Counter
from itertools import permutations
from pathlib import Path
import argparse
import re

N = 15
BASELINE = 4334493536305030883929928032
TOP = tuple(range(1, N))
TARGETS = set(permutations(TOP, 3))

LARGEST = re.compile(r"fixed farthest value at distance (\d+) cumulative nodes \d+ pruned \d+ leaves \d+")
COMPLETE = re.compile(
    r"verified 15 largest-value distances \[(\d+),(\d+)\]"
    r"(?: second \[(\d+),(\d+)\])?(?: third \[(\d+),(\d+)\])?"
    r" nodes \d+ pruned \d+ leaves \d+ minimizers \d+"
)


def cover(first, second=None, third=None):
    levels = (first, second or (1,14), third or (1,14))
    for target in TARGETS:
        if all(lo <= d <= hi for d,(lo,hi) in zip(target, levels)):
            yield target


def check_baseline(text):
    assert f"order 15 increasing permanent {BASELINE}\n" in text
    assert "counterexample" not in text


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("prefix", type=Path)
    parser.add_argument("completed", type=Path)
    parser.add_argument("--consolidate", type=Path)
    args = parser.parse_args()
    coverage = Counter()
    prefix = args.prefix.read_text()
    check_baseline(prefix)
    for line in prefix.splitlines():
        if match := LARGEST.fullmatch(line):
            d = int(match.group(1))
            coverage.update(cover((d,d)))

    if args.completed.is_dir():
        completed = []
        for path in sorted(args.completed.glob("*.log")):
            contents = path.read_text()
            check_baseline(contents)
            completed.append(contents.splitlines()[-1])
    else:
        text = args.completed.read_text()
        check_baseline(text)
        completed = text.splitlines()[1:]
    for line in completed:
        match = COMPLETE.fullmatch(line)
        if not match:
            raise ValueError(f"Unrecognized completed run: {line}")
        values = match.groups()
        intervals = [None if values[i] is None else tuple(map(int,values[i:i+2]))
                     for i in (0,2,4)]
        coverage.update(cover(*intervals))

    duplicates = sorted(k for k,v in coverage.items() if v != 1)
    if duplicates:
        raise ValueError(f"Overlapping completed runs: {duplicates[:12]}")
    missing = TARGETS - coverage.keys()
    print(f"Order {N}: covered {len(coverage)}/{len(TARGETS)} distinct triples for the three largest bands")
    if missing:
        print("Unfinished largest-band distances:", sorted({key[0] for key in missing}))
        if args.consolidate:
            raise SystemExit("Cannot consolidate an incomplete computation.")
        return
    print(f"Increasing-order permanent {BASELINE}")
    if args.consolidate:
        args.consolidate.write_text(f"order 15 increasing permanent {BASELINE}\n"
                                    + "\n".join(completed) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
