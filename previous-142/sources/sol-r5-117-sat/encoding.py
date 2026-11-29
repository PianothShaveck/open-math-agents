#!/usr/bin/env python3
"""Generate AP-free set CNFs. Main variables x[1] through x[n]."""
from itertools import combinations
from pathlib import Path

WINDOWS = {115: 67, 112: 66, 108: 65, 104: 64, 103: 64, 100: 64,
           75: 48, 53: 35, 50: 33, 48: 32, 40: 28, 35: 24,
           24: 17, 23: 16, 5: 4}
STRIDES = {19: 16, 20: 16, 29: 21, 30: 21, 39: 28}
PROFILES = [(14, 14, 14, 14, 13), (15, 14, 14, 14, 12),
            (14, 15, 15, 14, 11), (13, 15, 15, 13, 13), (15, 15, 15, 16, 8),
            (15, 15, 16, 15, 8), (14, 16, 16, 15, 8), (14, 16, 17, 14, 8)]
FEATURES = ('base', 'windows', 'stride', 'parity', 'pairs', 'full', 'lean', 'hybrid', 'edge', 'no-global')
COMPACT_WINDOWS = (23, 24, 100, 103, 104, 108, 112, 115)

def aps(n):
    for d in range(1, (n - 1) // 4 + 1):
        for a in range(1, n - 4 * d + 1):
            yield tuple(range(a, a + 5 * d, d))

class CNF:
    def __init__(self, n):
        self.n = n
        self.clauses = []
        self.nodes = {}
        self.definitions = {}
        self.hints = []

    def var(self):
        self.n += 1
        return self.n

    def add(self, *lits):
        self.clauses.append(lits)

    def write(self, path, units=()):
        with Path(path).open('w') as f:
            f.write(f'p cnf {self.n} {len(self.clauses) + len(units)}\n')
            f.writelines(' '.join(map(str, c)) + (' ' if c else '') + '0\n'
                         for c in self.clauses)
            f.writelines(f'{lit} 0\n' for lit in units)

    def split(self, xs):
        # Align consecutive ranges to the same dyadic subtrees for reuse.
        if abs(xs[-1] - xs[0]) == len(xs) - 1:
            a, b = sorted((abs(xs[0]), abs(xs[-1])))
            pivot = ((b - 1) >> ((a - 1) ^ (b - 1)).bit_length() - 1)
            pivot <<= ((a - 1) ^ (b - 1)).bit_length() - 1
            mid = pivot - a + 1 if abs(xs[0]) == a else b - pivot
        else:
            mid = len(xs) // 2
        return xs[:mid], xs[mid:]

    def totals(self, xs, bound):
        """Forward totalizer: output j is forced true by >=j+1 true inputs."""
        bound = min(len(xs), bound)
        if len(xs) == 1:
            return xs[:bound]
        if bound == 0:
            return ()
        out = self.nodes.setdefault(xs, [])
        old = len(out)
        if old < bound:
            out.extend(self.var() for _ in range(bound - old))
            left, right = self.split(xs)
            a, b = self.totals(left, bound), self.totals(right, bound)
            for count in range(old + 1, bound + 1):
                for i in range(max(0, count - len(b)), min(len(a), count) + 1):
                    j = count - i
                    self.add(*([-a[i-1]] if i else []),
                             *([-b[j-1]] if j else []), out[count-1])
        return out[:bound]

    def thresholds(self, xs, limit):
        """Add reverse implications to make each selected totalizer output exact."""
        outputs = self.totals(xs, limit)
        if len(xs) <= 1:
            return outputs
        old = self.definitions.get(xs, 0)
        if old < len(outputs):
            left, right = self.split(xs)
            a, b = self.thresholds(left, limit), self.thresholds(right, limit)
            for count in range(old + 1, len(outputs) + 1):
                for i in range(max(0, count - 1 - len(right)), min(len(left), count - 1) + 1):
                    j = count - 1 - i
                    self.add(-outputs[count - 1],
                             *([a[i]] if i < len(left) else []),
                             *([b[j]] if j < len(right) else []))
            self.definitions[xs] = len(outputs)
        return outputs

    def atmost(self, xs, bound, guard=None):
        xs = tuple(xs)
        tail = (-guard,) if guard is not None else ()
        if bound < 0:
            self.add(*tail)
        elif bound == 0:
            for x in xs:
                self.add(-x, *tail)
        elif bound < len(xs):
            if bound == len(xs) - 1:
                self.add(*(-x for x in xs), *tail)
                return
            left, right = self.split(xs)
            a, b = self.totals(left, bound + 1), self.totals(right, bound + 1)
            for i in range(max(0, bound + 1 - len(b)), min(len(a), bound + 1) + 1):
                j = bound + 1 - i
                self.add(*([-a[i-1]] if i else []),
                         *([-b[j-1]] if j else []), *tail)

    def atleast(self, xs, bound, guard=None):
        xs = tuple(xs)
        self.atmost((-x for x in xs), len(xs) - bound, guard)

    def exact(self, xs, bound):
        xs = tuple(xs)
        self.atmost(xs, bound)
        self.atleast(xs, bound)

def small(n, k):
    f = CNF(n)
    for ap in aps(n):
        f.add(*(-x for x in ap))
    f.atleast(range(1, n + 1), k)
    return f

def reflected_profile(profile):
    return tuple(profile[(118 - residue) % 5] for residue in range(5))

def class_members(n, stride, residue):
    return tuple(range(residue or stride, n + 1, stride))

def build(k, profile=None, feature='full', controls=False):
    n = 117
    if profile is not None and (len(profile) != 5 or sum(profile) != k):
        raise ValueError('Profile must have five counts summing to k')
    stage = FEATURES.index(feature)
    compact = feature in ('lean', 'hybrid', 'edge')
    f = CNF(n)
    for ap in aps(n):
        f.add(*(-x for x in ap))
    if profile is None or (stage >= 1 and not compact and feature != 'no-global'):
        f.exact(range(1, n + 1), k)
    if profile is not None:
        for r, count in enumerate(profile):
            f.exact(class_members(n, 5, r), count)
    if stage >= 1:
        for length, cap in WINDOWS.items():
            if compact and (length not in COMPACT_WINDOWS or (feature == 'edge' and length < 100)):
                continue
            for start in range(1, n - length + 2):
                if length <= n // 2:
                    f.atmost(range(start, start + length), cap)
                else:
                    outside = (*range(1, start), *range(start + length, n + 1))
                    f.atleast(outside, k - cap)
        if k == 69 or controls:
            for point in (1, 2, 116, 117):
                f.add(point)
        for end, cap in ((5, 66), (9, 65), (13, 64)):
            for edge in (range(3, end + 1), range(118 - end, 116)):
                f.atleast(edge, (69 if controls else k) - cap - 2)
    if stage >= 2:
        for stride in (3, 4, 6):
            for residue in range(stride):
                points = class_members(n, stride, residue)
                f.atmost(points, STRIDES[len(points)])
        if profile is None:
            for residue in range(5):
                points = class_members(n, 5, residue)
                f.atmost(points, WINDOWS[len(points)])
    if stage >= 3:
        # The supplied parity certificates are for k=69. For controls,
        # callers can still check whether their points satisfy these ranges.
        if k == 69 or controls:
            for residue, low, high in ((0, 31, 37), (1, 32, 38)):
                points = class_members(n, 2, residue)
                f.atleast(points, low)
                f.atmost(points, high)
    if stage >= 4:
        zeros, asym = [], []
        for x in range(1, 59):
            y = 118 - x
            z, a = f.var(), f.var()
            f.add(-z, -x)
            f.add(-z, -y)
            f.add(x, y, z)
            f.add(-a, x, y)
            f.add(-a, -x, -y)
            f.add(a, -x, y)
            f.add(a, x, -y)
            zeros.append(z)
            asym.append(a)
            if feature == 'hybrid' and (x >= 42 or x % 5 == 4):
                f.hints.extend((z, a))
        if k > 60:
            f.add(*zeros)
        # If 59 is selected, at most 30 pairs have both points selected.
        f.atleast(asym, (69 if controls else k) - 61, guard=59)
    if stage >= 5 and (profile is None or profile == reflected_profile(profile)):
        # Accept the orientation with the lexicographically larger incidence vector.
        prefix = None
        for x in range(1, 59):
            y = 118 - x
            if prefix is None:
                f.add(x, -y)
            else:
                f.add(-prefix, x, -y)
            if x == 58:
                break
            equal = f.var()
            if prefix is not None:
                f.add(-equal, prefix)
            f.add(-equal, -x, y)
            f.add(-equal, x, -y)
            guard = () if prefix is None else (-prefix,)
            f.add(*guard, x, y, equal)
            f.add(*guard, -x, -y, equal)
            prefix = equal
    if feature == 'hybrid':
        # A free threshold variable is meaningful on both sides of a cube.
        # Use short prefixes around the center in the most studied classes.
        for stride, residue in ((5, 4), (5, 0), (5, 1), (5, 2), (5, 3), (3, 1), (4, 3)):
            group = class_members(n, stride, residue)
            for points in (group[:len(group) // 2], group[len(group) // 4:3 * len(group) // 4]):
                target = round(len(points) * (profile[residue] / len(group)
                               if stride == 5 and profile is not None else k / n))
                cap = min(len(points), target + 1)
                thresholds = f.thresholds(points, cap)
                f.hints.extend(thresholds[max(1, target - 2):cap])
    return f
