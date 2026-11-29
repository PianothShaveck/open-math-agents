#!/usr/bin/env python3
"""Verify encoding controls, benchmark variants, and run certified cubes."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import shutil
import re
from signal import SIGALRM
from statistics import median
from time import monotonic

from encoding import FEATURES, PROFILES, build, small
from experiment import solve, check, timed, load_model, counts, verify_large, witness_file

def control_points():
    source = Path('../sol-mod5-avx/sym117-68.txt')
    if not source.is_file():
        source = Path('../sym117-68.txt')
    symmetric = set(map(int, source.read_text().split()))
    print(f'symmetric witness source={source}', flush=True)
    assert 89 in symmetric and 87 not in symmetric
    asymmetric = (symmetric - {89}) | {87}
    if min(asymmetric ^ {118 - x for x in asymmetric}) not in asymmetric:
        asymmetric = {118 - x for x in asymmetric}
    assert asymmetric != {118 - x for x in asymmetric}
    return (('symmetric', symmetric), ('asymmetric', asymmetric))

def controls(folder=Path('controls')):
    folder.mkdir(parents=True, exist_ok=True)
    examples = control_points()
    asymmetric = examples[1][1]
    for stage in FEATURES:
        for name, points in examples:
            profile = counts(points, 5)
            result = verify_large(points, 68, profile, stage, name == 'symmetric', controls=True)
            print(f'{stage} {name} {result}', flush=True)
            base = folder / f'{stage}-{name}'
            cnf = base.with_suffix('.pos.cnf')
            units = tuple(x if x in points else -x for x in range(1, 118))
            f = build(68, profile, stage, controls=True)
            f.write(cnf, units)
            positive = base.with_suffix('.pos.log')
            assert solve(cnf, positive, seconds=15) == 10
            assert load_model(positive, cnf, 117) == points
            witness_file(base.with_suffix('.witness'), points)
            # Force an AP in an otherwise unpinned formula.
            cnf, lrat = base.with_suffix('.neg.cnf'), base.with_suffix('.neg.lrat')
            f.write(cnf, (3, 4, 5, 6, 7))
            assert solve(cnf, base.with_suffix('.neg.log'), lrat, seconds=15) == 20
            assert check((cnf, lrat), base.with_suffix('.neg.check.log')) == 0
    # The asymmetrical actual profile legitimately skips reflection. Test the
    # full lex relation on the same known witness with a reflection-invariant root.
    base = folder / 'lex-asymmetric'
    f = build(68, feature='full', controls=True)
    for name, points, expected in (('canonical', asymmetric, 10),
                                    ('reflected', {118 - x for x in asymmetric}, 20)):
        prefix = base.with_name(f'{base.name}-{name}')
        units = tuple(x if x in points else -x for x in range(1, 118))
        cnf = prefix.with_suffix('.cnf')
        f.write(cnf, units)
        solver_log = prefix.with_suffix('.log')
        if expected == 10:
            assert solve(cnf, solver_log, seconds=15) == expected
            assert load_model(solver_log, cnf, 117) == points
        else:
            lrat = prefix.with_suffix('.lrat')
            assert solve(cnf, solver_log, lrat, seconds=15) == expected
            assert check((cnf, lrat), prefix.with_suffix('.check.log')) == 0
    print('CONTROLS PASSED', flush=True)

def root(folder, profile_number, stage='full'):
    cnf = folder / f'{stage}.cnf'
    profile = PROFILES[profile_number]
    f = build(69, profile, stage)
    f.write(cnf)
    (folder / 'hints.txt').write_text(''.join(f'{v}\n' for v in sorted(set(f.hints))))
    print(f'{cnf} profile={profile} vars={f.n} clauses={len(f.clauses)}', flush=True)
    return cnf

def first_sat(result, cnf, log, dest, profile_number, stage, units=()):
    if result != 10:
        return
    points = load_model(log, cnf, 117)
    assert all((abs(lit) in points) == (lit > 0) for lit in units if abs(lit) <= 117)
    print('COUNTEREXAMPLE ' + verify_large(points, 69, PROFILES[profile_number], stage),
          flush=True)
    witness_file(dest, points)

def benchmark(folder, profile_number, seconds):
    stages = ('base', 'windows', 'full')
    cases = [(stage, root(folder, profile_number, stage)) for stage in stages]
    def job(case):
        stage, cnf = case
        log, proof = folder / f'{stage}.bench.log', folder / f'{stage}.bench.lrat'
        result = solve(cnf, log, proof, seconds)
        first_sat(result, cnf, log, folder / f'{stage}.witness', profile_number, stage)
        return stage, cnf, result, proof
    with ThreadPoolExecutor(max_workers=3) as pool:
        cases = list(pool.map(job, cases))
    for stage, cnf, result, proof in cases:
        if result == 20:
            trimmed = trim(cnf, proof)
            assert check((cnf, trimmed), folder / f'{stage}.bench.check.log') == 0
            print(f'PROFILE {PROFILES[profile_number]} VERIFIED UNSAT by {stage}', flush=True)

def read_cubes(path):
    cubes = []
    for line in path.read_text().splitlines():
        lits = tuple(map(int, line.split()))
        assert lits[-1] == 0 and all(lits[:-1])
        assert len({abs(x) for x in lits[:-1]}) == len(lits) - 1
        cubes.append(lits[:-1])
    assert cubes
    return cubes

def write_cubes(path, cubes):
    path.write_text(''.join(' '.join(map(str, (*cube, 0))) + '\n' for cube in cubes))

def blocked(root_path, cubes, path):
    with root_path.open() as f:
        _, _, variables, _ = f.readline().split()
    with path.open('w') as f:
        f.write(f'p cnf {variables} {len(cubes)}\n')
        for cube in cubes:
            f.write(' '.join(map(str, (*(-x for x in cube), 0))) + '\n')

def cover(root_path, folder, unit_path, cubes):
    formula = folder / 'cover.cnf'
    proof = folder / 'cover.lrat'
    blocked(root_path, cubes, formula)
    assert solve(formula, folder / 'cover.log', proof, seconds=15) == 20
    assert check(('--cover', root_path, unit_path, proof), folder / 'cover.check.log') == 0
    for name, changed, rc in (('missing', cubes[1:], 1), ('duplicate', cubes + cubes[:1], 1)):
        if not changed:
            continue
        units = folder / f'cover.{name}.units'
        write_cubes(units, changed)
        log = folder / f'cover.{name}.check.log'
        assert check(('--cover', root_path, units, proof), log) == rc
        if name == 'missing':
            bad = folder / 'cover.missing.cnf'
            log = folder / 'cover.missing.solve.log'
            blocked(root_path, changed, bad)
            assert solve(bad, log, seconds=15) == 10
            points = load_model(log, bad, int(bad.read_text().split()[2]))
            assert all((abs(lit) in points) == (lit > 0) for lit in cubes[0])
    return proof

def trim(cnf, proof):
    trimmed = proof.with_suffix('.trim.lrat')
    result = timed(['./lrat-trim', cnf, proof, trimmed], proof.with_suffix('.trim.log'),
                   kib=1_750_000)
    return trimmed if result == 20 else proof

def append_units(root_path, cnf, units):
    with root_path.open() as src, cnf.open('w') as dest:
        _, _, nv, nc = src.readline().split()
        dest.write(f'p cnf {nv} {int(nc) + len(units)}\n')
        shutil.copyfileobj(src, dest)
        dest.writelines(f'{lit} 0\n' for lit in units)

def generate_cubes(root_path, folder, leaves, scoring, main_variables=117):
    unit_path = folder / 'cubes.units'
    hints = folder / 'hints.txt'
    command = ['./cuber', root_path, main_variables, leaves, unit_path,
               hints if scoring == 'hybrid' and hints.exists() else '-', scoring]
    manifest = folder / 'cubing.sha256'
    inputs = (root_path, Path('./cuber'), *([hints] if command[-2] != '-' else []))
    fingerprint = ' '.join(sha256(p.read_bytes()).hexdigest() for p in inputs)
    fingerprint += f' {main_variables} {leaves} {scoring}'
    if manifest.exists():
        assert manifest.read_text() == fingerprint, f'Cubing changed in {folder}, use a fresh directory'
        assert unit_path.exists()
    elif unit_path.exists():
        assert scoring == 'classic' and len(read_cubes(unit_path)) == leaves, (
            f'Existing cubes in {folder} lack provenance, use a fresh directory')
    else:
        assert timed(command, folder / 'cuber.log') == 0
        manifest.write_text(fingerprint)
    cubes = read_cubes(unit_path)
    proof_cover = cover(root_path, folder, unit_path, cubes)
    return cubes, unit_path, proof_cover

def cubing_controls(folder, stage, scoring, leaves):
    for name, points in control_points():
        sub = folder / name
        sub.mkdir(parents=True, exist_ok=True)
        profile = counts(points, 5)
        verify_large(points, 68, profile, stage, name == 'symmetric', controls=True)
        formula = build(68, profile, stage, controls=True)
        root_path = sub / 'root.cnf'
        formula.write(root_path)
        (sub / 'hints.txt').write_text(''.join(f'{v}\n' for v in sorted(set(formula.hints))))
        cubes, _, _ = generate_cubes(root_path, sub, leaves, scoring)
        # Fix the original point projection and search only for its encoding extensions.
        units = tuple(x if x in points else -x for x in range(1, 118))
        pos = sub / 'positive.cnf'
        formula.write(pos, units)
        pos_log = sub / 'positive.log'
        assert solve(pos, pos_log, seconds=15) == 10
        assignment = load_model(pos_log, pos, formula.n)
        assert assignment & set(range(1, 118)) == points
        matching = [i for i in range(len(cubes))
                    if all((abs(lit) in assignment) == (lit > 0) for lit in cubes[i])]
        assert len(matching) == 1
        i, = matching
        neg, proof = sub / 'forced-ap.cnf', sub / 'forced-ap.lrat'
        formula.write(neg, (*(3, 4, 5, 6, 7), *reversed(cubes[i])))
        # Confirm the negation is UNSAT by forcing an AP while keeping the
        # control cube which otherwise contains the checked positive model.
        assert solve(neg, sub / 'forced-ap.log', proof, seconds=15) == 20
        assert check((neg, proof), sub / 'forced-ap.check.log') == 0
        print(f'CONTROL {stage}/{scoring}/{leaves} {name} SAT in cube {i}, '
              'forced AP UNSAT with Lean-checked LRAT', flush=True)

TIMEOUT_EXIT_CODES = (0, -SIGALRM, 128 + SIGALRM)

SOLVER_STATS = re.compile(r'^c conflicts:\s+(\d+)\s+([0-9.]+)', re.M)

def summarize(folder, results, started):
    timings, rates, conflicts = [], [], []
    for i, _, _, _ in results:
        log = (folder / 'jobs' / f'{i:03}.log').read_text()
        timing = re.search(r'wall=([0-9.]+)', log)
        rate = SOLVER_STATS.search(log)
        if timing:
            timings.append(float(timing[1]))
        if rate:
            conflicts.append(int(rate[1]))
            rates.append(float(rate[2]))
    print(f'SUMMARY {folder} solved_unsat={sum(r[2] == 20 for r in results)} '
          f'solved_sat={sum(r[2] == 10 for r in results)} jobs={len(results)} '
          f'timeouts={sum(r[2] in TIMEOUT_EXIT_CODES for r in results)} conflicts={sum(conflicts)} '
          f'median_rate={median(rates) if rates else 0:.1f} '
          f'sum_solver_wall={sum(timings):.2f}s campaign_wall={monotonic() - started:.2f}s',
          flush=True)

def conquer(root_path, folder, profile_number, seconds, workers, leaves, stage, scoring='classic',
            samples=None, resume_budget=False):
    started = monotonic()
    m = 29 if profile_number == 'smoke' else 117
    cubes, units, proof_cover = generate_cubes(root_path, folder, leaves, scoring, m)
    jobs = folder / 'jobs'
    jobs.mkdir(exist_ok=True)

    def job(case):
        i, cube = case
        base = jobs / f'{i:03}'
        cnf, log, proof = (base.with_suffix(s) for s in ('.cnf', '.log', '.lrat'))
        # Check.lean reads cube literals in reverse DIMACS order.
        append_units(root_path, cnf, tuple(reversed(cube)))
        status = log.with_suffix('.exit')
        if status.is_file() and log.is_file():
            previous = int(status.read_text())
            if previous == 20 and proof.is_file():
                return i, cnf, 20, proof
            if resume_budget and previous in TIMEOUT_EXIT_CODES:
                stats = log.read_text()
                limit = re.search(r'setting time limit to (\d+) seconds', stats)
                wall = re.search(r'wall=([0-9.]+)', stats)
                if limit and wall and int(limit[1]) >= seconds and float(wall[1]) >= seconds - 0.05:
                    return i, cnf, previous, proof
        status.unlink(missing_ok=True)
        rc = solve(cnf, log, proof, seconds)
        if rc != 20 and proof.exists():
            proof.unlink()
        if rc == 10:
            if profile_number == 'smoke':
                raise AssertionError('Small UNSAT instance unexpectedly SAT')
            first_sat(rc, cnf, log, base.with_suffix('.witness'), profile_number, stage, cube)
        return i, cnf, rc, proof

    cases = list(enumerate(cubes))
    if samples and samples < len(cases):
        cases = [cases[(2 * i + 1) * len(cases) // (2 * samples)] for i in range(samples)]
    with ThreadPoolExecutor(max_workers=workers) as pool:
        results = list(pool.map(job, cases))
    summarize(folder, results, started)
    errors = [(i, rc) for i, _, rc, _ in results if rc not in (*TIMEOUT_EXIT_CODES, 10, 20)]
    if errors:
        print(f'SOLVER ERRORS {errors}', flush=True)
    proofs = []
    for i, cnf, rc, proof in results:
        if rc == 20:
            trimmed = trim(cnf, proof)
            checked = check((cnf, trimmed), jobs / f'{i:03}.check.log') == 0
            if not checked and trimmed != proof:
                checked = check((cnf, proof), jobs / f'{i:03}.original.check.log') == 0
                trimmed = proof
            if checked:
                proofs.append(trimmed)
            else:
                print(f'UNCERTIFIED {folder} cube {i}: Lean rejected the proof', flush=True)
    count = len(proofs)
    print(f'CUBES: {count}/{len(cubes)} Lean-verified UNSAT; '
          f'{sum(rc == 10 for _, _, rc, _ in results)} SAT', flush=True)
    if count == len(cubes):
        assert check(('--cubes', root_path, units, proof_cover, *proofs),
                     folder / 'cubes.check.log') == 0
        print(f'{folder}: CERTIFIED UNSAT', flush=True)
    return count == len(cubes), any(rc == 10 for _, _, rc, _ in results)

def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=('controls', 'cubing-controls', 'bench', 'cubes', 'smoke'))
    parser.add_argument('--profile', type=int, choices=range(len(PROFILES)), default=0)
    parser.add_argument('--seconds', type=int, default=60)
    parser.add_argument('--workers', type=int, choices=range(1, 7), default=6)
    parser.add_argument('--leaves', type=int, choices=range(32, 257), default=32)
    parser.add_argument('--stage', choices=FEATURES, default='full')
    parser.add_argument('--folder', type=Path)
    parser.add_argument('--scoring', choices=('classic', 'ap', 'hybrid'), default='classic')
    parser.add_argument('--resume-budget', action='store_true',
                        help='Reuse completed timeout jobs that already reached this budget')
    parser.add_argument('--samples', type=int, choices=range(1, 257), metavar='1..256')
    args = parser.parse_args()
    if args.mode == 'controls':
        controls(args.folder or Path('controls'))
        return
    folder = args.folder or Path('smoke' if args.mode == 'smoke' else f'profile{args.profile}')
    folder.mkdir(parents=True, exist_ok=True)
    if args.mode == 'cubing-controls':
        cubing_controls(folder, args.stage, args.scoring, args.leaves)
    elif args.mode == 'bench':
        benchmark(folder, args.profile, args.seconds)
    elif args.mode == 'smoke':
        cnf = folder / 'root.cnf'
        small(29, 22).write(cnf)
        conquer(cnf, folder, 'smoke', args.seconds, args.workers, args.leaves, args.stage, args.scoring)
    else:
        cnf = root(folder, args.profile, args.stage)
        conquer(cnf, folder, args.profile, args.seconds, args.workers, args.leaves, args.stage,
                args.scoring, args.samples, args.resume_budget)

if __name__ == '__main__':
    main()
