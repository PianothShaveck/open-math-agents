"""Generate rational interval incompatibility certificates for the 9/14 block."""

from itertools import combinations, product
from pathlib import Path

pairs = list(combinations(range(7), 2))
rows = []
for c0, s0, s1 in product(range(2), range(3), range(3)):
    row = []
    for rest in product(range(3), repeat=4):
        steps = (s0, s1, *rest)
        carries = [c0]
        for step in steps:
            carries.append(carries[-1] + step)
        w = [14 * c + 2 * (c % 2) for c in carries]
        if len(set(steps)) == 1:
            row.append(0)
            continue
        for (i, j), (a, b) in product(pairs, repeat=2):
            if (w[j] - w[i] - 9) * (b - a) >= (w[b] - w[a] + 9) * (j - i):
                row.append(i * 343 + j * 49 + a * 7 + b)
                break
        else:
            raise AssertionError((c0, steps))
    rows.append(row)

body = ",\n".join("  #[" + ", ".join(map(str, row)) + "]" for row in rows)
Path("WaveThreeWideTable.lean").write_text(
    "module\n\n@[expose] public section\n\ndef Erdos142WaveThree.wideCerts : Array (Array Nat) := #[\n" + body + "\n]\n",
    encoding="utf-8",
)
print("9/14 block: 1452 excluded carry patterns, 6 affine carry patterns")
