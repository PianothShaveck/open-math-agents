"""Compatible modular obstruction for all finite prime sieves of the center sumset."""
from math import gcd, isqrt, prod


TEN = (0, 2, 3, 10, 12, 17, 18, 23, 32, 33)


def four(x, m):
    return (6*x - 1) * (6*x + 1) * (6*(m-x) - 1) * (6*(m-x) + 1)


def represent(factors, m):
    """Return two admissible residues summing to m modulo Q = product of given powers."""
    assert 5 in factors and 7 in factors
    c = next(c for c in TEN if (m-c) % 35 in TEN)
    x, period = 0, 1
    for p, exponent in sorted(factors.items()):
        assert p >= 2 and exponent >= 1 and all(p%d for d in range(2, isqrt(p)+1))
        if p in (5, 7):
            z = c % p
        elif p in (2, 3):
            z = 0
        else:
            z = next(i for i in range(5) if four(i, m) % p)
        assert four(z, m) % p
        power = p**exponent
        x += period * (((z-x) * pow(period, -1, power)) % power)
        period *= power
    y = (m-x) % period
    assert (x+y-m) % period == 0
    assert x % 35 in TEN and y % 35 in TEN
    assert gcd(four(x, m), period) == 1
    return x, y


if __name__ == '__main__':
    for f in ({5:1, 7:1}, {5:2, 7:2}, {5:1, 7:1, 11:1}, {2:1, 3:1, 5:1, 7:1, 11:1}):
        q = prod(p**e for p, e in f.items())
        for m in range(q):
            represent(f, m)
        print(f'Every target checked modulo {q}')
    print('Example with higher prime powers:', represent({2:7,3:5,5:4,7:4,11:2,13:2,17:1},10**70+9))
