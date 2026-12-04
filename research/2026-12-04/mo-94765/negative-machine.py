"""Enumerate the finite LSD-profile automata for negative decimal boundaries."""
from collections import deque
from itertools import product
import argparse


def digit_sum(number):
    return sum(map(int, str(number)))


def transitions(multiplier, carry, digit):
    return divmod(multiplier * digit + carry, 10)


def find_exceptions(a, c, multipliers):
    # The low k columns of t*(a*10^k-c) are 10^k-t*c.
    # Remaining entries start at 9*(k+1)-s(t*(a*10^k-c)).
    start = tuple((t - 1, 9 - digit_sum(t * a - 1) + digit_sum(t * c - 1))
                  for t in multipliers)
    # The upper addend is s(t-1-final carry), possibly different from s(t-1).
    max_extra = [max(map(digit_sum, range(t))) for t in multipliers]
    seen = set()
    queue = deque([(start, 0, 0, ())])
    exceptions = []
    while queue:
        state, length, inner_nonzero, digits = queue.popleft()
        key = state, length, inner_nonzero
        if key in seen:
            continue
        seen.add(key)
        for digit in range(10 if length else 9):
            next_state = []
            for t, (carry, remain), extra in zip(multipliers, state, max_extra):
                following, output = transitions(t, carry, digit)
                remain -= output
                if remain < -extra:
                    break
                next_state.append((following, remain))
            else:
                next_length = min(5, length + 1)
                # Positions strictly between LSD and MSD are forbidden for a boundary.
                if (digit <= 8 and next_length == 5 and inner_nonzero
                    and all(remain == -digit_sum(t - 1 - carry)
                            for t, (carry, remain) in zip(multipliers, next_state))):
                    z = sum(d * 10**i for i, d in enumerate((*digits, digit)))
                    width = len(digits) + 1
                    x = a * 10**(width - 1) - c
                    y = 10**width - 1 - z
                    assert all(digit_sum(t * x) == digit_sum(t * y) for t in multipliers)
                    exceptions.append((x, y))
                queue.append((tuple(next_state), next_length,
                              inner_nonzero or bool(length and digit), (*digits, digit)))
    return len(seen), sorted(set(exceptions))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-multiplier", type=int, default=16)
    args = parser.parse_args()
    multipliers = tuple(range(1, args.max_multiplier + 1))
    max_states = 0
    survivors = []
    for a, c in product(range(2, 11), range(1, 10)):
        states, exceptions = find_exceptions(a, c, multipliers)
        max_states = max(max_states, states)
        if exceptions:
            survivors.append((a, c, states, exceptions))
    print("multipliers", multipliers)
    print("largest number of states", max_states)
    print("exceptional (a,c) pairs", len(survivors))
    for details in survivors:
        print(details)


if __name__ == "__main__":
    main()
