from itertools import combinations
from math import prod

PRIMES = (3, 5, 7, 11, 13, 17, 19)
TARGET = 21
CUTOFF = 64


def signed_divisors(primes):
    for size in range(len(primes) + 1):
        for selected in combinations(primes, size):
            sign = (-1) ** (len(primes) - size)
            yield prod(selected), sign


def coefficient_prefix(primes, cutoff):
    """Expand the squarefree cyclotomic product in Z[z]/(z^(cutoff+1))."""
    coefficients = [1] + [0] * cutoff
    for divisor, sign in signed_divisors(primes):
        if sign == -1:
            for j in range(divisor, cutoff + 1):
                coefficients[j] += coefficients[j - divisor]
        else:
            for j in range(cutoff, divisor - 1, -1):
                coefficients[j] -= coefficients[j - divisor]
    return coefficients


def coefficient_prefix_derivative(primes, cutoff):
    """Compute the same prefix using the logarithmic derivative recurrence."""
    signed = list(signed_divisors(primes))
    sums = [0] + [
        sum(divisor * sign for divisor, sign in signed if j % divisor == 0)
        for j in range(1, cutoff + 1)
    ]
    coefficients = [1]
    for j in range(1, cutoff + 1):
        numerator = -sum(sums[i] * coefficients[j - i] for i in range(1, j + 1))
        quotient, remainder = divmod(numerator, j)
        if remainder:
            raise ArithmeticError(f'nonintegral coefficient at degree {j}')
        coefficients.append(quotient)
    return coefficients


def verify(primes):
    degree = prod(p - 1 for p in primes)
    cutoff = min(CUTOFF, degree // 2)
    first = coefficient_prefix(primes, cutoff)
    second = coefficient_prefix_derivative(primes, cutoff)
    if first != second:
        raise ArithmeticError(f'coefficient disagreement for {primes}')
    count = 2 * sum(c != 0 for c in first)
    complete = 2 * cutoff == degree
    if complete:
        count -= first[-1] != 0
    if not complete and count <= TARGET:
        raise ArithmeticError(f'prefix bound insufficient for {primes}')
    return count, complete, cutoff


def main():
    classes = {2: [1]}
    verified = 0
    for size in range(1, len(PRIMES) + 1):
        for primes in combinations(PRIMES, size):
            index = prod(primes)
            count, complete, cutoff = verify(primes)
            relation = '=' if complete else '>='
            print(f'{index}: support {relation} {count}, checked through {cutoff}')
            if complete and count <= TARGET:
                classes.setdefault(count, []).append(index)
            verified += 1
    if verified != 127 or TARGET in classes:
        raise ArithmeticError('the range or conclusion did not verify')
    print(f'{verified} nonempty prime subsets checked. Index 1 has two terms.')
    print('All odd squarefree indices with at most 21 terms:')
    for count, indices in sorted(classes.items()):
        print(f'{count}: {", ".join(map(str, sorted(indices)))}')


if __name__ == '__main__':
    main()
