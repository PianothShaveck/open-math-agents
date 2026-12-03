"""Compare the OEIS definition, Mathematica loop bounds and a downloaded b-file."""
import sys
from math import isqrt
from pathlib import Path
from check_growth import quadruple_counts


def published_loop_counts(limit):
    counts = [0] * (limit + 1)
    for z in range(isqrt(limit//4) + 1):
        for y in range(z, isqrt((limit-z*z)//2) + 1):
            for x in range(y, isqrt(limit-y*y-z*z) + 1):
                if isqrt(x-y)**2 != x-y:
                    continue
                partial = x*x + y*y + z*z
                for w in range(isqrt(limit-partial) + 1):
                    n = partial + w*w
                    if 4*z*z <= n and 2*y*y <= n-z*z:
                        counts[n] += 1
    return counts


def main(path):
    published = {}
    for line in Path(path).read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            n, count = map(int, line.split())
            published[n] = count
    limit = max(published)
    assert set(published) == set(range(limit+1))
    data = [published[n] for n in range(limit+1)]
    ordered = quadruple_counts(limit)[0]
    original = published_loop_counts(limit)
    print(f"Compared {limit+1} b-file entries.")
    print("Disagreements with Mathematica loop:", sum(a != b for a,b in zip(data, original)))
    print("Disagreements with written definition:", sum(a != b for a,b in zip(data, ordered)))
    print("First discrepancies (n, b-file, ordered):",
          [(n, a, b) for n,(a,b) in enumerate(zip(data, ordered)) if a != b][:10])
    print("Indices unique only under the written definition:",
          [n for n,(a,b) in enumerate(zip(data, ordered)) if a != 1 and b == 1])
    assert original == data


if __name__ == "__main__":
    main(sys.argv[1])
