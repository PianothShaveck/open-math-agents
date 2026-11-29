#!/usr/bin/env python3
"""Independently verify AP-free witnesses and generate the finite-bound certificates."""
from collections import Counter
from dataclasses import dataclass
from itertools import combinations
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent


@dataclass(frozen=True)
class Witness:
    n: int
    sites: tuple[int, ...]

    @property
    def size(self):
        return len(self.sites)


def progressions(sites, k):
    """Enumerate by pairs of selected endpoints, independently of the searchers."""
    selected = set(sites)
    aps = []
    for a, last in combinations(sorted(selected), 2):
        d, remainder = divmod(last - a, k - 1)
        if not remainder and all(a + i * d in selected for i in range(1, k - 1)):
            aps.append(tuple(range(a, last + 1, d)))
    return aps


def verify(witness, k, conflicts=0, size=None):
    if size is not None and witness.size != size:
        raise ValueError(f"wrong size for {witness}")
    if tuple(sorted(set(witness.sites))) != witness.sites:
        raise ValueError(f"unordered or duplicated entries in {witness}")
    if not witness.sites or witness.sites[0] < 1 or witness.sites[-1] > witness.n:
        raise ValueError(f"out of range for {witness}")
    aps = progressions(witness.sites, k)
    if len(aps) != conflicts:
        raise ValueError(f"claimed {conflicts} APs but found {aps} in {witness}")
    return aps


def read_table():
    exact = dict(
        tuple(map(int, row.split()))
        for row in (PARENT / "b003004.txt").read_text().splitlines()
        if row.strip()
    )
    assert sorted(exact) == list(range(1, 116))
    known = {n: Witness(n, tuple(range(1, n + 1))) for n in range(1, 5)}
    known[5] = Witness(5, (1, 2, 3, 4))
    for row in (PARENT / "published-witnesses.txt").read_text().splitlines():
        match = re.fullmatch(r"a\((\d+)\)=(\d+) from \{([^}]+)\}", row)
        if match:
            n = int(match[1])
            size = int(match[2])
            sites = tuple(map(int, re.findall(r"\d+", match[3])))
            assert size == exact[n]
            known[n] = Witness(n, sites)
    assert known.keys() == exact.keys()
    for n, witness in known.items():
        verify(witness, 5, size=exact[n])
    return known


def read_candidates(path, k, search=False):
    if not path.exists():
        return []
    candidates = []
    for row in path.read_text().splitlines():
        numbers = tuple(map(int, row.split()))
        n, size = numbers[:2]
        conflicts = numbers[2] if search else 0
        sites = numbers[3 if search else 2:]
        witness = Witness(n, sites)
        aps = verify(witness, k, conflicts, size)
        if search and n == 117 and size == 69:
            counts = tuple(Counter(x % 5 for x in sites)[r] for r in range(5))
            assert all(a >= b for a, b in zip(counts, (7, 9, 9, 7, 7), strict=True))
        if search:
            print(f"{path.name}: N={n} size={size} APs={aps}")
        if not conflicts:
            candidates.append(witness)
    return candidates


def fibre_product(n, known):
    capacities = []
    for r in range(1, 6):
        width = (n - r) // 5 + 1
        capacities.append((known[width].size, r, width))
    sites = sorted(
        r + 5 * (x - 1)
        for _, r, width in sorted(capacities, reverse=True)[:4]
        for x in known[width].sites
    )
    return Witness(n, tuple(sites))


def naive_constructions(last, known):
    """Two separated intervals and two digits in a no-carry radix."""
    concatenate = {}
    product = {}
    for a, A in known.items():
        for b, B in known.items():
            # A five-term AP crossing two blocks has at least three in one block.
            gap = (max(a, b) - 1) // 2
            width = a + gap + b
            if width <= last and A.size + B.size > len(concatenate.get(width, ())):
                concatenate[width] = A.sites + tuple(x + a + gap for x in B.sites)
            # The radix is larger than every absolute second difference of a low digit.
            radix = 2 * (a - 1) + 1
            width = a + (b - 1) * radix
            if width <= last and A.size * B.size > len(product.get(width, ())):
                product[width] = tuple(low + (high - 1) * radix
                                       for high in B.sites for low in A.sites)
    for family in (concatenate, product):
        for width, sites in family.items():
            verify(Witness(width, sites), 5)
    return [
        [max((len(v) for width, v in family.items() if width <= n), default=0)
         for n in range(last + 1)]
        for family in (concatenate, product)
    ]


def best_subintervals(candidates, k, first=119, last=160):
    best = {}
    for n in range(first, last + 1):
        for source in candidates:
            for offset in range(max(0, source.n - n) + 1):
                sites = tuple(x - offset for x in source.sites if offset < x <= offset + n)
                if n not in best or len(sites) > best[n].size:
                    best[n] = Witness(n, sites)
        verify(best[n], k)
    return best


def emit_lean(bounds):
    text = (HERE / "CertificateTemplate.lean").read_text()
    body = [text, """theorem control_positive : 4 ≤ Erdos142.r 5 5 := by
  apply bound_of_certificate 5 5 30
  all_goals decide +kernel

theorem control_negative : ¬ valid 5 5 62 := by decide +kernel

"""]
    names = ["control_positive", "control_negative"]
    for k, rows in bounds.items():
        last_n, last_size = None, None
        for n, witness in rows.items():
            name = f"lower_{k}_{n}"
            body.append(f"theorem {name} : {witness.size} ≤ Erdos142.r {k} {n} := by\n")
            if witness.size == last_size:
                body.append(f"  exact lower_{k}_{last_n}.trans (r_mono {k} {last_n} {n} (by decide))\n\n")
            else:
                mask = sum(1 << x for x in witness.sites)
                body.append(f"  apply bound_of_certificate {k} {n} {mask}\n"
                            "  all_goals decide +kernel\n\n")
                last_n, last_size = n, witness.size
            names.append(name)
    body.append("end Erdos142NewFinite\n\n")
    body.extend(f"#print axioms Erdos142NewFinite.{name}\n" for name in names)
    (HERE / "NewLowerBounds.lean").write_text("".join(body))


def write_witnesses(path, rows):
    with path.open("w") as f:
        for n, witness in rows.items():
            print(n, witness.size, *witness.sites, file=f)


def main():
    known = read_table()
    verify(Witness(5, (1, 2, 3, 4)), 5, size=4)
    assert verify(Witness(5, (1, 2, 3, 4, 5)), 5, 1) == [(1, 2, 3, 4, 5)]
    assert verify(Witness(6, tuple(range(1, 7))), 5, 2) == [
        (1, 2, 3, 4, 5), (2, 3, 4, 5, 6)
    ]
    assert len(verify(Witness(13, (1, 4, 7, 10, 13)), 5, 1)) == 1
    for filename, n, size in (("witness116.txt", 116, 68), ("sym117-68.txt", 117, 68),
                              ("local118-69.txt", 118, 69), ("local119-69.txt", 119, 69),
                              ("local120-70.txt", 120, 70)):
        known[n] = Witness(n, tuple(map(int, (PARENT / filename).read_text().split())))
        verify(known[n], 5, size=size)

    candidates = list(known.values())
    fibre = {n: fibre_product(n, known) for n in range(118, 161)}
    for w in fibre.values():
        verify(w, 5)
    candidates.extend(fibre.values())
    separated, scaled = naive_constructions(160, known)
    for filename in ("ascending.txt", "descending.txt", "refined.txt", "structured.txt"):
        candidates.extend(read_candidates(HERE / filename, 5))
    for filename in ("control118.txt", "control5.txt", "targeted.txt",
                     "targeted-extra.txt", "n119.txt", "focused.txt"):
        candidates.extend(read_candidates(HERE / filename, 5, search=True))
    bounds = {5: best_subintervals(candidates, 5, first=118)}
    write_witnesses(HERE / "frontier-bounds.txt", bounds[5])
    with (HERE / "frontier-comparison.tsv").open("w") as f:
        print("N\tbest\tfour_mod5_classes\tseparated_concat\tno_carry_product", file=f)
        for n, w in bounds[5].items():
            print(n, w.size, fibre[n].size, separated[n], scaled[n], sep="\t", file=f)
    for k in (4, 6):
        other = read_candidates(HERE / f"r{k}.txt", k)
        if other and max(w.n for w in other) == 160:
            bounds[k] = best_subintervals(other, k)
            write_witnesses(HERE / f"r{k}-bounds.txt", bounds[k])
    emit_lean(bounds)
    for k, rows in bounds.items():
        thresholds = {}
        for n, w in rows.items():
            for size in range(1, w.size + 1):
                thresholds.setdefault(size, n)
        print(f"k={k} thresholds: " + " ".join(f"{size}@{n}" for size, n in thresholds.items()
                                                 if size >= rows[min(rows)].size))


if __name__ == "__main__":
    main()
