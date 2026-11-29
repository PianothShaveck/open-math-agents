#!/usr/bin/env python3
import argparse
from concurrent.futures import ThreadPoolExecutor
from itertools import combinations
from pathlib import Path
import re
import subprocess

from encoding import COMPACT_WINDOWS, FEATURES, PROFILES, STRIDES, WINDOWS, build, small, reflected_profile

CADICAL = '/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical'
STRIDE_SIZES = tuple(STRIDES)
SMALL_WINDOWS = (5, 23, 24, 35, 40, 48, 50, 53)
SOLVER_KIB = 300_000
PARTIAL = 'partial'

def limits(kib):
    return ['prlimit', f'--as={kib * 1024}', '--']

def timed(command, path, kib=SOLVER_KIB):
    path = Path(path)
    with path.open('w') as log:
        p = subprocess.run(['/usr/bin/time', '-f', 'wall=%e rss_kib=%M',
                            *limits(kib), *map(str, command)],
                           stdout=log, stderr=subprocess.STDOUT)
    lines = path.read_text().splitlines()
    summary = [line for line in lines if line.startswith(('s ', 'c conflicts:', 'wall='))]
    proof_actions = next((line for line in reversed(lines) if 'check=' in line), None)
    if proof_actions:
        summary.append(proof_actions)
    result = f'{path} exit={p.returncode} ' + ' | '.join(summary)
    path.with_suffix('.exit').write_text(str(p.returncode) + '\n')
    print(result, flush=True)
    return p.returncode

def solve(cnf, log, proof=None, seconds=None, options=(), kib=SOLVER_KIB):
    cmd = [CADICAL, *options]
    if seconds is not None:
        cmd += ['-t', seconds]
    if proof is not None:
        cmd += ['--lrat', '--checkproof=0', cnf, proof]
    else:
        cmd += [cnf]
    return timed(cmd, log, kib)

def check(args, log, kib=1_800_000):
    return timed(['env', 'LEAN_STACK_SIZE_KB=8192', 'LEAN_MAIN_USE_THREAD=0',
                  'LEAN_NUM_THREADS=1', 'MIMALLOC_ARENA_RESERVE=64', './check', *args], log, kib)

def load_model(path, cnf, n):
    words = [int(raw) for ln in Path(path).read_text().splitlines() if ln.startswith('v ')
             for raw in ln.split()[1:] if raw != '0']
    assignment = {abs(x): x > 0 for x in words}
    assert len(assignment) == len(words)
    with Path(cnf).open() as f:
        _, _, num_vars, expected = f.readline().split()
        assert set(assignment) == set(range(1, int(num_vars) + 1))
        actual = 0
        for line in f:
            lits = list(map(int, line.split()))
            assert lits[-1] == 0 and all(lits[:-1])
            assert any(assignment[abs(x)] == (x > 0) for x in lits[:-1]), line
            actual += 1
        assert actual == int(expected)
    return {x for x in range(1, n + 1) if assignment[x]}

def no_aps(points, n, k):
    assert len(points) == k and all(1 <= p <= n for p in points)
    # Independent of the encoder's enumeration of all AP clauses.
    found = [(a, a + d, a + 2 * d, a + 3 * d, b)
             for a, b in combinations(sorted(points), 2)
             if (b - a) % 4 == 0 and (d := (b - a) // 4)
             and {a + d, a + 2 * d, a + 3 * d} <= points]
    assert not found, found

def counts(points, modulus):
    return tuple(sum(p % modulus == r for p in points) for r in range(modulus))

def verify_large(points, k, profile, feature, fixed_symmetric=False, controls=False):
    no_aps(points, 117, k)
    stage = FEATURES.index(feature)
    if profile is not None:
        assert counts(points, 5) == profile
    if stage >= 1:
        for length, cap in WINDOWS.items():
            if ((feature in ('lean', 'hybrid', 'edge') and length not in COMPACT_WINDOWS)
                    or (feature == 'edge' and length < 100)):
                continue
            assert all(len(points.intersection(range(start, start + length))) <= cap
                       for start in range(1, 119 - length)), (length, cap)
        if k == 69 or controls:
            assert {1, 2, 116, 117} <= points
        for end, cap in ((5, 66), (9, 65), (13, 64)):
            start = set(range(3, end + 1))
            assert min(len(points & start), len(points & {118 - x for x in start})) >= (69 if controls else k) - cap - 2
    if stage >= 2:
        for d in (3, 4, 5, 6):
            for residue in range(d):
                if d == 5 and profile is not None:
                    continue
                size = sum(x % d == residue for x in range(1, 118))
                cap = (WINDOWS if d == 5 else STRIDES)[size]
                assert counts(points, d)[residue] <= cap
    evens, odds = counts(points, 2)
    if stage >= 3 and (k == 69 or controls):
        assert 31 <= evens <= 37 and 32 <= odds <= 38
    reflected = {118 - x for x in points}
    zeros = sum(not {x, 118 - x} & points for x in range(1, 59))
    asym = len(points - reflected)
    if fixed_symmetric:
        assert not asym
    if stage >= 4:
        assert k <= 60 or zeros >= 1
        assert 59 not in points or asym >= (69 if controls else k) - 61
    if stage >= 5 and (profile is None or profile == reflected_profile(profile)):
        discrepancy = points ^ reflected
        assert not discrepancy or min(discrepancy) in points
    return (f'k={k} APs=0 profile={counts(points, 5)} parity={(evens, odds)} '
            f'stride3={counts(points, 3)} stride4={counts(points, 4)} '
            f'stride6={counts(points, 6)} zeros={zeros} asym={asym} center={59 in points}')

def witness_file(path, points):
    Path(path).write_text(' '.join(map(str, sorted(points))) + '\n')

def cap_job(n, cap, out):
    stem = out / f'L{n}'
    pos, neg = stem.with_suffix('.pos.cnf'), stem.with_suffix('.neg.cnf')
    pos_log, neg_log = stem.with_suffix('.pos.log'), stem.with_suffix('.neg.log')
    lrat = stem.with_suffix('.lrat')
    small(n, cap).write(pos)
    small(n, cap + 1).write(neg)
    assert solve(pos, pos_log, seconds=120) == 10
    points = load_model(pos_log, pos, n)
    no_aps(points, n, cap)
    witness_file(stem.with_suffix('.witness'), points)
    assert solve(neg, neg_log, lrat, seconds=120) == 20
    return n, cap, neg, lrat

def run_caps(sizes):
    out = Path('caps')
    out.mkdir(exist_ok=True)
    with ThreadPoolExecutor(max_workers=5) as pool:
        candidates = list(pool.map(lambda n: cap_job(n, STRIDES.get(n, WINDOWS.get(n)), out),
                                   sizes))
    for n, cap, cnf, lrat in candidates:
        assert check((cnf, lrat), out / f'L{n}.check.log') == 0
        print(f'CERTIFIED L={n} r5={cap}: SAT AP-free witness and Lean-checked LRAT', flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=('caps', 'small-windows'))
    args = parser.parse_args()
    run_caps(STRIDE_SIZES if args.command == 'caps' else SMALL_WINDOWS)

if __name__ == '__main__':
    main()
