"""Solve disjoint cubes, refining leaves whose proof search times out."""
import argparse
from collections import deque
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
import fcntl
from itertools import combinations
import os
from pathlib import Path
import signal
import stat
import subprocess

from provenance import cnf, lits, serialize
from resources import INVALID_RAW_PROOF, check_disk, discard_pending, sync_directory, tag_lock


def read_cubes(text):
    cubes = []
    for line in text.splitlines():
        *cube, end = map(int, line.split())
        assert end == 0 and all(cube) and len(cube) == len(set(map(abs, cube)))
        cubes.append(tuple(cube))
    assert cubes
    return cubes


def validate_cover(cubes):
    sets = [set(cube) for cube in cubes]
    assert all(any(-x in right for x in left) for left, right in combinations(sets, 2))
    depth = max(map(len, cubes))
    assert sum(1 << (depth - len(cube)) for cube in cubes) == 1 << depth


def artifact(tag, extension):
    return tag.with_name(tag.name + extension)


def nonempty(path):
    try:
        info = path.stat()
    except FileNotFoundError:
        return False
    return stat.S_ISREG(info.st_mode) and info.st_size > 0


def write_cube(tag, variables, clauses, cube):
    write_verified(artifact(tag, ".cnf"), serialize(variables, clauses + [lits((x,)) for x in cube]))


def partition(path, n, depth):
    result = subprocess.run(["nice", "-n", "10", "./cube", path, str(n), str(depth)], check=True,
                            capture_output=True, text=True)
    cubes = read_cubes(result.stdout)
    validate_cover(cubes)
    return cubes


def initial_cubes(work, n, depth, endpoint_cases):
    if not endpoint_cases:
        return partition(work / "root.cnf", n, depth)
    left, right = endpoint_cases
    return [(-left,), (left, -right), (left, right)]


def prepare(work, n, depth, variables, clauses, endpoint_cases):
    path = work / "cubes.units"
    if not path.exists():
        cubes = initial_cubes(work, n, depth, endpoint_cases)
        write_verified(path, b"".join(lits(cube) for cube in cubes))
        sync_directory(work)
    cubes = read_cubes(path.read_text())
    validate_cover(cubes)
    for i, cube in enumerate(cubes):
        write_cube(work / f"cube-{i}", variables, clauses, cube)
    return cubes


def has_proof(tag):
    return any(nonempty(artifact(tag, suffix)) for suffix in (".trim.lrat", ".lrat"))


def run_solver(tag, seconds, cold=False):
    check_disk()
    with subprocess.Popen(
        ["bash", "w32/solve.sh", str(seconds), tag],
        env=dict(os.environ, W32_REFINE_TIMEOUTS="1", W32_COLD_SOLVE=str(int(cold))),
        start_new_session=True,
    ) as solver:
        try:
            while True:
                try:
                    return solver.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    check_disk()
        except BaseException:
            try:
                os.killpg(solver.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
            try:
                solver.wait(timeout=5)
            except subprocess.TimeoutExpired:
                try:
                    os.killpg(solver.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
            raise


def solve(tag, seconds):
    status = run_solver(tag, seconds)
    if status == INVALID_RAW_PROOF:
        print(f"{tag}: restarting with a cold solve after a malformed raw proof", flush=True)
        status = run_solver(tag, seconds, cold=True)
    log = artifact(tag, ".solve.log")
    if status == 10:
        raise RuntimeError(f"{tag}: SAT result in {log}")
    if status != 0:
        raise RuntimeError(f"{tag}: exit {status}; inspect {log} and {artifact(tag, '.trim.log')}")
    return nonempty(artifact(tag, ".trim.lrat"))


def refine(work, n, depth, variables, clauses, cubes, initial_seconds, branch_seconds):
    accepted = {}
    branches = work / "branches"
    pending = deque(((i,), cube, work / f"cube-{i}") for i, cube in enumerate(cubes))
    jobs = {}
    workers = 8
    pool = ThreadPoolExecutor(max_workers=workers)

    def split(key, cube, tag):
        check_disk()
        with tag_lock(tag).open("w") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            if has_proof(tag):
                pending.appendleft((key, cube, tag))
                return
            parts = partition(artifact(tag, ".cnf"), n, depth)
            if len(parts) == 1:
                raise RuntimeError(f"{tag}: timed out and lookahead cannot refine it")
            branches.mkdir(exist_ok=True)
            print(f"{tag}: refining into {len(parts)} subcubes", flush=True)
            children = []
            for i, part in enumerate(parts):
                child = (*key, i)
                child_cube = cube + part
                child_tag = branches / ("cube-" + "-".join(map(str, child)))
                write_cube(child_tag, variables, clauses, child_cube)
                children.append((child, child_cube, child_tag))
            sync_directory(branches)
            discard_pending(tag)
            pending.extendleft(reversed(children))

    try:
        while pending or jobs:
            check_disk()
            while pending and len(jobs) < workers:
                key, cube, tag = pending.popleft()
                first_child = branches / ("cube-" + "-".join(map(str, (*key, 0))))
                if not has_proof(tag) and artifact(first_child, ".cnf").exists():
                    split(key, cube, tag)
                    continue
                seconds = initial_seconds if len(key) == 1 else branch_seconds
                jobs[pool.submit(solve, tag, seconds)] = key, cube, tag
            if not jobs:
                continue
            done, _ = wait(jobs, timeout=3, return_when=FIRST_COMPLETED)
            for future in done:
                key, cube, tag = jobs.pop(future)
                if future.result():
                    accepted[key] = cube, tag
                    print(f"{tag}: checked trimmed UNSAT proof", flush=True)
                else:
                    split(key, cube, tag)
    finally:
        pool.shutdown(cancel_futures=True)
    return [accepted[key] for key in sorted(accepted)]


def write_verified(path, expected):
    if path.exists():
        assert path.read_bytes() == expected, path
    else:
        temporary = path.with_name(path.name + ".pending")
        with temporary.open("wb") as output:
            output.write(expected)
            output.flush()
            os.fsync(output.fileno())
        temporary.replace(path)


def materialize(work, leaves):
    if all(tag == work / f"cube-{i}" for i, (_, tag) in enumerate(leaves)):
        return
    cubes = [cube for cube, _ in leaves]
    validate_cover(cubes)
    final = work / "refined"
    final.mkdir(exist_ok=True)
    proofs = []
    for i, (_, tag) in enumerate(leaves):
        check_disk()
        write_verified(final / f"cube-{i}.cnf", artifact(tag, ".cnf").read_bytes())
        proof = artifact(tag, ".trim.lrat")
        assert nonempty(proof), proof
        proofs.append(os.path.relpath(proof, start=final))
    write_verified(final / "root.cnf", (work / "root.cnf").read_bytes())
    # Filesystems such as exFAT cannot hardlink the proofs. Keep each proof in place.
    write_verified(final / "proofs.paths", ("\n".join(proofs) + "\n").encode())
    write_verified(final / "cubes.units", b"".join(lits(cube) for cube in cubes))
    sync_directory(final)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("work", type=Path)
    parser.add_argument("n", type=int)
    parser.add_argument("depth", type=int)
    parser.add_argument("--initial-seconds", type=int, default=600)
    parser.add_argument("--branch-seconds", type=int, default=600)
    parser.add_argument("--refine-depth", type=int, default=2)
    parser.add_argument("--endpoint-cases", type=int, nargs=2)
    parser.add_argument("--prepare-only", action="store_true")
    args = parser.parse_args()
    check_disk()
    variables, clauses = cnf(args.work / "root.cnf")
    cubes = prepare(args.work, args.n, args.depth, variables, clauses, args.endpoint_cases)
    if not args.prepare_only and not nonempty(args.work / "refined" / "cubes.units"):
        leaves = refine(args.work, args.n, args.refine_depth, variables, clauses, cubes,
                        args.initial_seconds, args.branch_seconds)
        materialize(args.work, leaves)


if __name__ == "__main__":
    main()
