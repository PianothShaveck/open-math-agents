#!/usr/bin/env python3
"""Generate exact carry certificates for the nine-term affine lift."""

from itertools import combinations, product
from pathlib import Path

pairs = list(combinations(range(9), 2))
rows = []
excluded = 0
for first in product(range(2), *(range(3) for _ in range(4))):
    c, *prefix = first
    row = []
    for rest in product(range(3), repeat=4):
        steps = prefix + list(rest)
        carries = [c]
        for step in steps:
            carries.append(carries[-1] + step)
        w = [6*s + s%2 for s in carries]
        if len(set(steps)) == 1:
            row.append(0)
            continue
        for i, j in pairs:
            for a, b in pairs:
                if (w[j]-w[i]-4)*(b-a) >= (w[b]-w[a]+4)*(j-i):
                    row.append(729*i + 81*j + 9*a + b)
                    break
            else:
                continue
            break
        else:
            raise AssertionError((c, steps))
        excluded += 1
    rows.append(row)

header = "module\n\n@[expose] public section\n\nnamespace Erdos142WaveFour\n\n"
groups = []
for index in range(18):
    body = ",\n".join("  #[" + ", ".join(map(str, row)) + "]"
                       for row in rows[9*index:9*(index+1)])
    groups.append(f"def group{index} : Array (Array Nat) := #[\n{body}\n]\n")
names = ", ".join(f"group{i}" for i in range(18))
Path("AffineNineTable.lean").write_text(
    header + "\n".join(groups) + "\ndef affineNineCerts : Array (Array (Array Nat)) := #["
    + names + "]\n\nend Erdos142WaveFour\n", encoding="utf-8")
print(f"affine density=2/3: {excluded} incompatible carry patterns, 6 affine patterns")
