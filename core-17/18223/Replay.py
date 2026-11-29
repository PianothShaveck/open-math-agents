"""Arithmetic and frontier checks for Derivation.md (standard library only)."""


def mu(n):
    r, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            if n % p == 0:
                return 0
            r = -r
        p += 1
    return -r if n > 1 else r


def cyclotomic_at(n, x):
    num = den = 1
    for k in range(1, n + 1):
        if n % k == 0:
            m = mu(n // k)
            if m == 1:
                num *= x ** k - 1
            elif m == -1:
                den *= x ** k - 1
    assert num % den == 0
    return num // den


def least_prime_factor(n):
    p = 2
    while p * p <= n:
        if n % p == 0:
            return p
        p += 1
    return n


def admissible_u(n):
    while n > 1:
        p = least_prime_factor(n)
        if p < 283 or p % 8 not in (1, 3):
            return False
        n //= p
    return True


def order(base, p):
    k, y = 1, base % p
    while y != 1:
        y = y * base % p
        k += 1
    return k


# Section 1: Phi_{4d}(2) = 1+4mu(d), Phi_{12d}(2) = 1+4mu(3d) mod 16.
for d in [5, 7, 11, 35, 55, 77, 385, 283, 293, 283 * 293, 25, 49]:
    assert cyclotomic_at(4 * d, 2) % 16 == (1 + 4 * mu(d)) % 16
    assert cyclotomic_at(12 * d, 2) % 16 == (1 + 4 * mu(3 * d)) % 16
for p in (16381, 1048573, 2228221):
    assert order(2, p) % 9 == 0
print("Section 1: residues mod 16 and 9 | ord for stored 5 mod 8 primes verified.")

# Section 2: a = bitlen(17^b)-1 at b=10004 and a_S >= 13.
b = 10004
a = (17 ** b).bit_length() - 1
assert a == 40890 and 128 * 2 ** a < 65 * 17 ** b < 130 * 2 ** a
m = a + 13  # 5,13,3,7 give 7; two binary roots 1 each; their 3 mod 4 children >=2 each
while m % 12 != 6:
    m += 1
assert m == 40914
print("Section 2: a =", a, "; m >=", m)

# Per-root table, using the first admissible b reported by Erdos1052H3Branch18223Colour.py.
# Section 4 proves a_S >= 14. The identity retains the larger charge for composite u.
first = {100: 10004, 101: 17173, 88: 83338, 5: 100511, 87: 120005, 1: 137178, 86: 230006}


def distinct_prime_count(n):
    primes = set()
    while n > 1:
        p = least_prime_factor(n)
        primes.add(p)
        n //= p
    return len(primes)


revised = {}
for root, b in first.items():
    a = (17 ** b).bit_length() - 1
    m = a + 13  # 5,13,3,7 give 7; two binary roots 1 each; their 3 mod 4 children >=2 each
    while m % 12 != 6:
        m += 1
    print(f"root {root}: b>={b} a>={a} m>={m} e>={-(-b // 512) * 512}")
    u = -(-m // 6) | 1
    while least_prime_factor(u) < 283:
        u += 2
    print(f"    with all prime factors of u >= 283: m >= {6 * u} = 6*{u}")
    while not admissible_u(u) or 6 * u < a + 7 * 2 ** distinct_prime_count(u):
        u += 2
    revised[root] = 6 * u
    print(f"    with the H3 residue classes and Section 4: m >= {6 * u} = 6*{u}")
assert revised == {
    100: 40962, 101: 70386, 88: 340674, 5: 410898,
    87: 490566, 1: 560886, 86: 940242,
}

# The components of 5 and 13 in every saved root are {3,5,7,13}, contributing v2 = 7.
import json
from pathlib import Path
cut7 = Path(__file__).resolve().parent.parent / "Erdos1052H3Branch18223-cut7.json"
if cut7.exists():
    for row in json.loads(cut7.read_text()):
        X = row["X"]
        reach = {5, 13}
        changed = True
        while changed:
            new = {d for p in reach for d in X if (p + 1) % d == 0} - reach
            changed = bool(new)
            reach |= new
        assert reach == {3, 5, 7, 13}, row["root"]
    print("Components of 5 and 13 are {3,5,7,13} on all 13 roots.")

# Section 3: no stored open vertex can be supplied by either seed (all 13 + 219 rows).
cut8 = cut7.with_name("Erdos1052H3Branch18223-cut8.json")
if cut7.exists() and cut8.exists():
    rows = json.loads(cut7.read_text()) + json.loads(cut8.read_text())
    assert len(rows) == 232
    for row in rows:
        X = row["X"]
        for d in X:
            if d in (5, 13) or any((p + 1) % d == 0 for p in X):
                continue
            v = ((d - 1) & -(d - 1)).bit_length() - 1
            if v >= 2:
                assert d in (16381, 1048573, 2228221) and v < 10
                assert (d - 1) % 9 == 0 and pow(2, (d - 1) // 3, d) != 1
    print("Section 3: every stored open needs an ordinary supplier (232 rows).")
