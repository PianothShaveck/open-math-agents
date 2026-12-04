"""Compare both counting conventions with every term of the published A271775 b-file."""
from collections import Counter
from hashlib import sha256
from math import isqrt
from urllib.request import Request, urlopen

url = "https://oeis.org/A271775/b271775.txt"
with urlopen(Request(url, headers={"User-Agent": "A271775 sequence comparison"}), timeout=15) as page:
    data = page.read()
published = {}
for line in data.decode().splitlines():
    line = line.partition("#")[0].strip()
    if line:
        n, a = map(int, line.split())
        published[n] = a
bound = max(published)
assert set(published) == set(range(bound + 1))
written, program = Counter(), Counter()
for y in range(isqrt(bound // 2) + 1):
    for d in range(isqrt(isqrt(bound) - y) + 1):
        x = y + d*d
        norm = x*x + y*y
        if norm > bound:
            break
        for z in range(min(y, isqrt(bound - norm)) + 1):
            partial = norm + z*z
            for w in range(isqrt(bound - partial) + 1):
                n = partial + w*w
                if z <= w:
                    written[n] += 1
                if 4*z*z <= n:
                    program[n] += 1
diff = [n for n in published if written[n] != published[n]]
bad = [n for n in published if program[n] != published[n]]
print("URL", url, "SHA256", sha256(data).hexdigest())
print("range", (0, bound), "written differences", len(diff), "program differences", len(bad))
print("first differences (n, written, b-file):", [(n, written[n], published[n]) for n in diff[:12]])
print("written unique but published nonunique:", [n for n in diff if written[n] == 1])
if bad:
    raise ValueError(f"Program disagrees at {bad[:20]}")
