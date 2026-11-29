#!/usr/bin/env python3
"""Recheck wave-two records and regenerate the Lean statements and witness table."""
from bisect import bisect_left, bisect_right
from collections import Counter
import re

from verify_generate import HERE, PARENT, Witness, verify
from wave2_search import BANKS, WORK, load_rows

CERTIFICATE = HERE / "Wave2LowerBounds.lean"
MARKER = "-- Generated bounds follow.\n"


def baseline():
    statements = (HERE / "NewLowerBounds.lean").read_text()
    values = {(int(k), int(n)): int(size) for k, n, size in re.findall(
        r"theorem lower_([456])_(\d+) : (\d+) ≤ Erdos142\.r [456] \d+", statements
    )}
    if set(values) != {(k, n) for k in BANKS for n in range(118 if k == 5 else 119, 161)}:
        raise ValueError("unexpected Wave 1 theorem coverage")
    result = {(k, n): (size, "certificate") for (k, n), size in values.items()}
    for k in BANKS:
        old = list(load_rows(HERE / BANKS[k]))
        for n, size, _, sites in old:
            verify(Witness(n, sites), k, size=size)
            if values[k, n] != size:
                raise ValueError(f"Wave 1 witness and theorem disagree at {k=}, {n=}")
        if k != 5:
            for n in (117, 118):
                result[k, n] = (max(len(row) for row in windows(old, n)), "cropped witness")
        result.update({(k, n): (values[k, 160], "monotonicity") for n in range(161, 201)})
    prior_117 = tuple(map(int, (PARENT / "sym117-68.txt").read_text().split()))
    verify(Witness(117, prior_117), 5, size=68)
    result[5, 117] = (68, "prior witness")
    return result


def windows(rows, n):
    for _, _, _, sites in rows:
        span = sites[-1] - sites[0] + 1
        if span <= n:
            yield tuple(x - sites[0] + 1 for x in sites)
            continue
        for offset in range(sites[0] - 1, sites[-1] - n + 1):
            lo = bisect_right(sites, offset)
            hi = bisect_left(sites, offset + n + 1)
            yield tuple(x - offset for x in sites[lo:hi])


def verified_rows(k):
    unique = set()
    paths = sorted(WORK.glob(f"k{k}*.txt"))
    if k == 5:
        paths.extend(sorted(WORK.glob("focus*.txt")))
    for path in paths:
        for n, size, _, sites in load_rows(path):
            verify(Witness(n, sites), k, size=size)
            unique.add((n, size, 0, sites))
    return sorted(unique)


def generate():
    old = baseline()
    lean = [CERTIFICATE.read_text().split(MARKER)[0], MARKER, "\n"]
    names = []
    expected = {}
    with (HERE / "wave2-improvements.tsv").open("w") as report, \
         (HERE / "wave2-witnesses.txt").open("w") as witnesses:
        print("k", "N", "previous", "new", "previous_source", sep="\t", file=report)
        print("# k N cardinality   increasing list of integer points", file=witnesses)
        for k in BANKS:
            rows = verified_rows(k)
            if not rows:
                continue
            last_certified = {}
            for n in range(117, 201):
                size, source = old[k, n]
                sites = max(windows(rows, n), key=lambda s: (len(s), -s[-1], s))
                if len(sites) <= size:
                    continue
                print(k, n, size, len(sites), source, sep="\t", file=report)
                name = f"lower_{k}_{n}"
                names.append(name)
                lean.append(f"theorem {name} : {len(sites)} ≤ Set.IsAPOfLengthFree.maxCard {k} {n} := by\n")
                prior = last_certified.get(len(sites))
                if prior is None:
                    bits = sum(1 << x for x in sites)
                    lean.append(f"  apply bound_of_certificate {k} {n} {bits}\n"
                                "  all_goals decide +kernel\n\n")
                    last_certified[len(sites)] = (n, sites)
                else:
                    prior_n, sites = prior
                    lean.append(f"  exact lower_{k}_{prior_n}.trans (r_mono {k} {prior_n} {n} "
                                "(by decide +kernel))\n\n")
                expected[k, n] = len(sites)
                print(k, n, len(sites), *sites, file=witnesses)
    lean.append("end Erdos142Wave2\n\n")
    lean.extend(f"#print axioms Erdos142Wave2.{name}\n" for name in names)
    CERTIFICATE.write_text("".join(lean))
    seen = set()
    for row in (HERE / "wave2-witnesses.txt").read_text().splitlines():
        if row.startswith("#"):
            continue
        k, n, size, *points = map(int, row.split())
        if (k, n) in seen or expected[k, n] != size:
            raise ValueError(f"wrong exported record at {k=}, {n=}")
        aps = verify(Witness(n, tuple(points)), k, size=size)
        seen.add((k, n))
        print(f"k={k} N={n}: range=1..{n}, distinct={size}, "
              f"{k}-APs={len(aps)}, witness={points[0]}..{points[-1]}")
    if seen != expected.keys():
        raise ValueError("the witness file is missing a record")
    print(f"Verified {len(names)} improvements. Counts by k: "
          f"{dict(Counter(int(name.split('_')[1]) for name in names))}.")


if __name__ == "__main__":
    generate()
