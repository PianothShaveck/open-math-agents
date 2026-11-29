"""Check trimmed LRAT leaves and assemble a checked cube partition."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stdout
import fcntl
import hashlib
from itertools import repeat
import os
from pathlib import Path
import re
import subprocess
import sys
import time

from provenance import cnf as read_cnf, cube_provenance
from resources import (INVALID_RAW_PROOF, check_disk, discard_pending, lock_directory, proof_slot,
                       sync_directory, tag_lock)


# Leaf checks and trims share six slots; trimmers also have their own limit.
TRIM_SLOTS = 2
PROOF_SLOTS = 6


def digest(path):
    with path.open("rb") as file:
        return hashlib.file_digest(file, "sha256").hexdigest()


def metrics(output):
    assert "check=true" in output and output.endswith("exit=0\n")
    match = re.search(r"([\d.]+) elapsed, (\d+) KiB peak RSS", output)
    assert match is not None
    return float(match[1]), int(match[2])


def check(*args, leaf=False):
    command = ["bash", "w32/check-one.sh", *args]
    if leaf:
        with proof_slot("check", PROOF_SLOTS) as fd:
            result = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                    text=True, env=dict(os.environ, W32_LEAF_CHECK="1"),
                                    pass_fds=(fd,))
    else:
        result = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True)
    result.check_returncode()
    return result.stdout


def checkpoint_file(work, cnf, proof):
    directory = work.parent if work.name == "refined" else work
    cache = directory / "checked-leaves"
    cache.mkdir(exist_ok=True)
    key = "-".join(map(digest, (Path("w32/build/check"), cnf, proof)))
    return cache / f"{key}.log"


def check_leaf(work, cnf, proof):
    if os.environ.get("W32_FRESH_REPLAY") == "1":
        output = check(cnf, proof, leaf=True)
        metrics(output)
        return output
    log = checkpoint_file(work, cnf, proof)
    lock_path = lock_directory() / log.with_suffix(".lock").name
    with lock_path.open("w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        if log.is_file():
            output = log.read_text()
            metrics(output)
            # The proof may have been checked under its staging or branch filename.
            _, separator, report = output.partition(": ")
            assert separator
            return f"{cnf} {proof}: {report}"
        output = check(cnf, proof, leaf=True)
        metrics(output)
        pending = log.with_suffix(".pending")
        pending.write_text(output)
        pending.replace(log)
        return output


def check_staged_proof(work, cnf, candidate):
    try:
        return check_leaf(work, cnf, candidate)
    except subprocess.CalledProcessError as error:
        rejected = error.returncode == 1
        parse_error = (error.returncode == 2 and
                       error.stdout.startswith(f"{candidate}: "))
        if not (rejected or parse_error):
            raise
        print(error.stdout, end="", flush=True)
        return None


def seal_leaf(tag):
    if not re.fullmatch(r"cube-(?:\d+-)*\d+", tag.name):
        raise ValueError(f"expected a cube tag: {tag}")
    work = tag.parent
    if work.name in ("branches", "refined"):
        work = work.parent
    cnf = tag.with_suffix(".cnf")
    raw = tag.with_suffix(".lrat")
    trimmed = tag.with_suffix(".trim.lrat")
    candidate = tag.with_suffix(".trim.pending.lrat")
    with tag_lock(tag).open("w") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        check_disk()
        if not trimmed.is_file() or trimmed.stat().st_size == 0:
            output = None
            if candidate.is_file() and candidate.stat().st_size:
                output = check_staged_proof(work, cnf, candidate)
                if output is None:
                    print(f"{candidate}: regenerating rejected staged proof", flush=True)
            if output is None:
                candidate.unlink(missing_ok=True)
                _, clauses = read_cnf(cnf)
                with (proof_slot("trim", TRIM_SLOTS) as trim_fd,
                      proof_slot("check", PROOF_SLOTS) as proof_fd):
                    result = subprocess.run(
                        ["/usr/bin/time", "-f", "%e elapsed, %M KiB peak RSS",
                         "prlimit", "--as=2300000000", "--", "./trim",
                         str(len(clauses)), raw, candidate],
                        pass_fds=(trim_fd, proof_fd),
                    )
                if result.returncode != 2:
                    result.check_returncode()
                    if not candidate.is_file() or candidate.stat().st_size == 0:
                        raise RuntimeError(f"{candidate}: trimmer produced no proof")
                    output = check_staged_proof(work, cnf, candidate)
                if output is None:
                    print(f"{raw}: proof failed validation; removing it for a fresh solve",
                          flush=True)
                    raw.unlink()
                    discard_pending(tag)
                    sys.exit(INVALID_RAW_PROOF)
            with candidate.open("rb") as proof_file:
                os.fsync(proof_file.fileno())
            candidate.replace(trimmed)
            output = output.replace(str(candidate), str(trimmed), 1)
        else:
            output = check_leaf(work, cnf, trimmed)
            with trimmed.open("rb") as proof_file:
                os.fsync(proof_file.fileno())
        sync_directory(trimmed.parent)
        raw.unlink(missing_ok=True)
        discard_pending(tag)
        print(output, end="", flush=True)


def early_checks(work, stop_file):
    def stopped():
        return ((stop_file is not None and stop_file.exists()) or
                (work / "refined" / "cubes.units").exists())

    while not stopped():
        check_disk()
        for directory in (work, work / "branches"):
            for proof in sorted(directory.glob("cube-*.lrat")):
                if stopped():
                    return
                if re.fullmatch(r"cube-(?:\d+-)*\d+", proof.stem):
                    seal_leaf(proof.with_suffix(""))
        time.sleep(3)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("directory", type=Path, nargs="?")
    parser.add_argument("proofs", nargs="*", type=Path)
    parser.add_argument("--seal", type=Path)
    parser.add_argument("--early", action="store_true")
    parser.add_argument("--stop-file", type=Path)
    args = parser.parse_args()
    if args.seal is not None:
        seal_leaf(args.seal)
        return
    work = args.directory
    if work is None:
        parser.error("provide a certificate directory or --seal TAG")
    if args.early:
        early_checks(work, args.stop_file)
        return
    root = work / "root.cnf"
    cubes = work / "cubes.units"
    assert len(args.proofs) == len(cubes.read_text().splitlines())
    with (work / "batch-provenance.log").open("w") as log, redirect_stdout(log):
        cube_provenance(work)

    output = check("--cover", root, cubes, work / "cover.lrat")
    print(output, end="", flush=True)
    elapsed, peak = metrics(output)
    cnfs = (work / f"cube-{i}.cnf" for i in range(len(args.proofs)))
    with ThreadPoolExecutor(max_workers=PROOF_SLOTS) as pool:
        for output in pool.map(check_leaf, repeat(work), cnfs, args.proofs):
            print(output, end="", flush=True)
            seconds, rss = metrics(output)
            elapsed += seconds
            peak = max(peak, rss)
    print(f"{root}: verified UNSAT using {len(args.proofs)} disjoint covering cubes")
    print(f"{elapsed:.2f} elapsed, {peak} KiB peak RSS")
    print("exit=0")


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as error:
        if error.stdout is None:
            raise
        print(error.stdout, end="", flush=True)
        sys.exit(error.returncode)
