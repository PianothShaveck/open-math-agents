"""Check the source and immediate-child restrictions on the two saved frontiers."""
import json
from pathlib import Path


def verify(rows):
    binary_candidates = {16381, 1048573, 2228221}
    # Each order is divisible by 9, whereas 9 does not divide 2m.
    for p in binary_candidates:
        assert (p - 1) % 9 == 0 and pow(2, (p - 1) // 3, p) != 1
    for row in rows:
        support = set(row["X"])
        assert {p for p in support if p % 8 == 5} <= binary_candidates | {5, 13}
        assert all(p % 1024 != 1 for p in support)
        available = sorted(p for p in support - {5, 13}
                           if all((q + 1) % p for q in support))
        products = [1]
        for p in available:
            products += [d * p for d in products]
        for d in products:
            if d == 1 or d % 512 != 1:
                continue
            candidate = 2 * d - 1
            delta = candidate - 1
            v = (delta & -delta).bit_length() - 1
            for s in range(9, v):
                assert pow(17, 1 << s, candidate) != candidate - 1


if __name__ == "__main__":
    for stage, size in [(7, 13), (8, 219)]:
        path = Path(__file__).with_name(f"Erdos1052H3Branch18223-cut{stage}.json")
        rows = json.loads(path.read_text())
        assert len(rows) == size
        verify(rows)
        print(f"Verified source and child restrictions on all {size} saved prefixes.")
