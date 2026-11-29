import argparse
from pathlib import Path

from verify import CNF, aps

parser = argparse.ArgumentParser()
parser.add_argument("--plain", action="store_true")
parser.add_argument("--exact-even", type=int, nargs="+", choices=range(30, 39))
args = parser.parse_args()
directory = Path("w2-4-parity")
directory.mkdir(exist_ok=True)


def exact_even_cases(counts):
    ends = {1, 2, 116, 117}
    residue_bounds = tuple(zip((7, 9, 9, 7, 8), (16, 17, 17, 16, 16)))
    for num_even in counts:
        formula = CNF(117)
        for x in sorted(ends):
            formula.add(x)
        for ap in aps(117):
            formula.add(*(-x for x in ap if x not in ends))
        for parity, count in ((0, num_even), (1, 69 - num_even)):
            sites = [x for x in range(1, 118) if x % 2 == parity]
            formula.interval(sites, count, count, ends)
        for width, cap in ((112, 66), (108, 65), (104, 64)):
            for first in range(1, 117 - width + 2):
                outside = list(range(1, first)) + list(range(first + width, 118))
                formula.interval(outside, 69 - cap, len(outside), ends)
        for residue, (lower, upper) in enumerate(residue_bounds):
            sites = [x for x in range(1, 118) if x % 5 == residue]
            formula.interval(sites, lower, upper, ends)
        formula.write(directory / f"117-69-even-exactly-{num_even}.cnf")


if args.exact_even:
    exact_even_cases(args.exact_even)
    raise SystemExit


for n, k, parity, lower in ((58, 40, None, None), (59, 41, None, None),
                            (117, 69, 0, 39), (117, 69, 1, 40)):
    if args.plain and n != 117:
        continue
    endpoints = {1, 2, 116, 117} if n == 117 and not args.plain else set()
    formula = CNF(n)
    for x in sorted(endpoints):
        formula.add(x)
    for ap in aps(n):
        formula.add(*(-x for x in ap if x not in endpoints))
    formula.interval(list(range(1, n + 1)), k, k, endpoints)
    if parity is not None:
        sites = [x for x in range(1, n + 1) if x % 2 == parity]
        formula.interval(sites, lower, len(sites), endpoints)
        if not args.plain:
            for width, cap in ((112, 66), (108, 65), (104, 64)):
                for first in range(1, n - width + 2):
                    outside = list(range(1, first)) + list(range(first + width, n + 1))
                    formula.interval(outside, k - cap, len(outside), endpoints)
        name = f"117-69-parity-{parity}-at-least-{lower}" + ("-plain" if args.plain else "")
    else:
        name = f"{n}-{k}"
    formula.write(directory / (name + ".cnf"))
