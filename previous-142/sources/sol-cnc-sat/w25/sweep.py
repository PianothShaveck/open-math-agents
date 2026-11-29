"""Infer upper bounds using only prefix bands checked earlier in this run."""
import argparse
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from encode import Formula, add_ap, add_lex, interval_counter, upper_table

TOOL = Path("/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin")
BASE = Path(__file__).resolve().parents[1]
HERE = Path(__file__).resolve().parent


def limit_solver():
    resource.setrlimit(resource.RLIMIT_AS, (205000 * 1024, 205000 * 1024))


def limit_checker():
    resource.setrlimit(resource.RLIMIT_AS, (2150000 * 1024, 2150000 * 1024))


def run(n_start, n_stop, seconds):
    ledger = HERE / "sweep.tsv"
    if not ledger.exists():
        ledger.write_text("n\tupper\tk\tclauses\tsolver_exit\tsolver_s\tcheck_exit\tcheck_s\tcheck_output\n")
    bounds = {}
    for line in ledger.read_text().splitlines()[1:]:
        n, cap, *_ = line.split("\t")
        bounds[int(n)] = int(cap)
    for n in range(n_start, n_stop + 1):
        if n in bounds:
            continue
        prior = {length: cap for length, cap in bounds.items() if length < n}
        for k in range(upper_table(n, prior)[n], 0, -1):
            tag = HERE / f"sweep-{n}-{k}"
            cnf = Formula(n, None)
            add_ap(cnf, n)
            add_lex(cnf, n)
            interval_counter(cnf, list(range(1, n+1)), k, k, upper_table(n, prior), False)
            cnf.write(str(tag))
            tag.with_suffix(".json").write_text(json.dumps({"n": n, "k": k, "used_bounds": prior}))
            start = time.monotonic()
            with tag.with_suffix(".sat.log").open("w") as log:
                rc = subprocess.run([TOOL / "cadical", "-t", str(seconds), "--lrat", "--binary",
                                     tag.with_suffix(".cnf"), tag.with_suffix(".lrat")],
                                    preexec_fn=limit_solver, stdout=log, stderr=subprocess.STDOUT).returncode
            sat_time = time.monotonic() - start
            if rc == 20:
                start = time.monotonic()
                checked = subprocess.run(["flock", HERE / "lean.lock", BASE / "check",
                                          tag.with_suffix(".cnf"), tag.with_suffix(".lrat")],
                                         preexec_fn=limit_checker, text=True, capture_output=True)
                check_time = time.monotonic() - start
                if checked.returncode != 0 or "check=true" not in checked.stdout:
                    raise RuntimeError(checked.stdout + checked.stderr)
                cap = k - 1
                bounds[n] = cap
                row = (n, cap, k, len(cnf.clauses), rc, f"{sat_time:.3f}",
                       checked.returncode, f"{check_time:.3f}", checked.stdout.strip().split(": ")[-1])
                with ledger.open("a") as file:
                    print(*row, sep="\t", file=file)
                print(*row, sep="\t", flush=True)
                continue
            print(f"n={n} k={k} solver_exit={rc} solver_s={sat_time:.3f}", flush=True)
            if rc == 10:
                pos = [int(x) for line in tag.with_suffix(".sat.log").read_text().splitlines()
                       if line.startswith("v ") for x in line[2:].split()]
                witness = {x for x in pos if 1 <= x <= n}
                assert len(witness) == k
                assert not any(all(a+i*d in witness for i in range(5))
                               for d in range(1, n//4+1) for a in range(1, n-4*d+1))
                tag.with_suffix(".witness").write_text(" ".join(map(str, sorted(witness))) + "\n")
            break


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("start", type=int)
    parser.add_argument("stop", type=int)
    parser.add_argument("seconds", type=int)
    args = parser.parse_args()
    run(args.start, args.stop, args.seconds)
