#!/usr/bin/env python3
"""Search for and resume kernel verification of interval RUP certificates."""

import argparse
from importlib.util import module_from_spec, spec_from_file_location
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile
import time


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.with_name("sol-construct-finite")))
from wave4_runtime import LEAN_BIN, Runtime, Stop, atomic_text, audit, sync_directory

spec = spec_from_file_location("wave3_rup", HERE / "wave3-rup.py")
wave3 = module_from_spec(spec)
spec.loader.exec_module(wave3)
rup = wave3.rup

TARGETS = [(64, 42), (65, 42), (70, 45), (75, 48)]
KNOWN_LOWER = {64: 44, 65: 44, 70: 48}
PROFILES = [("--stabilize=false", "--walk=false"), (), ("--plain",),
            ("--elim=false", "--walk=false")]


def header(out, namespace, dependencies):
    # Preserve Wave 3's checking setup and add the remaining public imports.
    from io import StringIO
    buf = StringIO()
    rup.write_header(buf, namespace, dependencies[0])
    start = f"public import {dependencies[0]}\n"
    out.write(buf.getvalue().replace(start, "".join(f"public import {d}\n" for d in dependencies), 1))


def generate(work, n, bound, proof_chunk, shard_size):
    clauses, hints = wave3.read_trimmed(work / "problem.cnf", work / "proof.lrat")
    if not hints:
        raise ValueError("the trace contains no RUP steps")
    name = f"Wave4R{n}B{bound}"
    staged = work / ".generating"
    if staged.exists():
        shutil.rmtree(staged)
    staged.mkdir()
    order = []
    database_parts = []
    for offset in range(0, len(clauses), shard_size):
        part = name + f"Data{len(database_parts) + 1}"
        with (staged / (part + ".lean")).open("w") as out:
            header(out, part, ["Rup"])
            rup.write_database(out, clauses[offset:offset + shard_size])
            out.write(f"end Erdos142Kernel.{part}\n")
        database_parts.append((part, offset))
        order.append([part, []])

    index = name + "Database"
    with (staged / (index + ".lean")).open("w") as out:
        header(out, name, [part for part, _ in database_parts])

        def dispatch(lo, hi):
            if hi - lo == 1:
                part, offset = database_parts[lo]
                location = f"(i - {offset})" if offset else "i"
                return f"{part}.database {location}"
            mid = (lo + hi) // 2
            lhs, rhs = dispatch(lo, mid), dispatch(mid, hi)
            return f"(bif i.blt {database_parts[mid][1]} then {lhs} else {rhs})"

        out.write(f"noncomputable def database (i : Nat) : Clause :=\n"
                  f"  {dispatch(0, len(database_parts))}\n\nend Erdos142Kernel.{name}\n")
    order.append([index, []])

    start = len(clauses) - len(hints)
    parts = []
    for offset in range(0, len(hints), proof_chunk):
        chunk = hints[offset:offset + proof_chunk]
        lo, hi = start + offset, start + offset + len(chunk)
        part = name + f"Part{len(parts) + 1}"
        with (staged / (part + ".lean")).open("w") as out:
            header(out, name, [index])
            groups = rup.write_blocks(out, lo, chunk, 8)
            out.write(f"theorem through{hi} {{env : Nat → Bool}}\n"
                      f"    (pref : PrefixSat database env {lo}) : PrefixSat database env {hi} := by\n")
            rup.write_group_chain(out, groups)
            out.write(f"end Erdos142Kernel.{name}\n")
        parts.append((part, hi))
        order.append([part, []])

    certificate = name + "Certificate"
    export = f"Erdos142Kernel.{name}.unsat"
    with (staged / (certificate + ".lean")).open("w") as out:
        header(out, name, [part for part, _ in parts])
        out.write(f"theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = {start})\n"
                  "    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by\n"
                  f"  apply Rup.refute (db := database) (idx := {len(clauses) - 1}) (by decide +kernel)\n"
                  "  intro env sat\n"
                  f"  have pref0 : PrefixSat database env {start} := by\n"
                  "    rw [← h]\n"
                  "    exact Rup.inputs_of_cnf matching sat\n")
        for i, (_, hi) in enumerate(parts, 1):
            out.write(f"  have pref{i} := through{hi} pref{i - 1}\n")
        out.write(f"  exact pref{len(parts)}\n\nend Erdos142Kernel.{name}\n\n#print axioms {export}\n")
    order.append([certificate, [export]])

    bound_module = name + "Bound"
    theorem = f"r5_{n}_le_{bound}"
    with (staged / (bound_module + ".lean")).open("w") as out:
        header(out, name + ".Proof", [certificate, "IntervalBounds"])
        out.write(f"theorem {theorem} : Set.IsAPOfLengthFree.maxCard 5 {n} ≤ {bound} := by\n"
                  f"  refine r_le_of_intervalCnf_unsat {n} {bound} [] (by decide +kernel)\n"
                  "    (by decide +kernel) (by decide +kernel) ?_ ?_\n"
                  f"  · apply {name}.unsat _ (by decide +kernel)\n"
                  "    unfold Rup.inputsMatch\n"
                  "    decide +kernel\n"
                  "  · simp\n\n"
                  f"end Erdos142Kernel.{name}.Proof\n\n"
                  f"#print axioms Erdos142Kernel.{name}.Proof.{theorem}\n")
    order.append([bound_module, [f"Erdos142Kernel.{name}.Proof.{theorem}"]])
    atomic_text(staged / "manifest.json", json.dumps(order, indent=2) + "\n")
    # The complete directory is installed last so an interrupted generation can restart.
    staged.rename(work / "lean")
    sync_directory(work)
    print(f"inputs={start} RUP_steps={len(hints)} hints={sum(map(len, hints))} "
          f"database_shards={len(database_parts)} proof_shards={len(parts)}", flush=True)


def lrat_has_root(path):
    # Read the tail of the proof, where CaDiCaL writes the empty clause.
    if not path.is_file():
        return False
    with path.open("rb") as data:
        data.seek(max(0, path.stat().st_size - 131072))
        lines = data.read().splitlines()
    return any(re.match(rb"^\d+\s+0(?:\s|$)", line) for line in lines)


def verify_sat(n, bound, logfile, destination):
    literals = [int(x) for line in logfile.read_text().splitlines() if line.startswith("v ")
                for x in line.split()[1:]]
    points = {x for x in literals if 1 <= x <= n}
    if len(points) <= bound or any(all(a + j*d in points for j in range(5))
                                   for a in points for d in range(1, (n-a)//4 + 1)):
        raise RuntimeError(f"invalid SAT witness in {logfile}")
    atomic_text(destination, " ".join(map(str, sorted(points))) + "\n")
    return len(points)


def solve(runtime, work, n, bound, workers, seconds):
    cnf = work / "problem.cnf"
    if not cnf.exists():
        temporary = cnf.with_suffix(".tmp")
        if runtime.run([sys.executable, "-B", str(HERE / "generate-r48.py"), str(n), str(bound)],
                       temporary) != 0:
            raise RuntimeError(f"CNF generation failed, see {temporary}")
        temporary.replace(cnf)
        sync_directory(work)

    proof = work / "proof.lrat"
    if proof.exists():
        return "UNSAT trace already staged"
    solver = LEAN_BIN / "cadical"
    if not solver.is_file():
        raise RuntimeError(f"offline CaDiCaL is missing from {solver}")
    checkpoint = work / "solver-round"
    attempt = int(checkpoint.read_text()) if checkpoint.is_file() else 0
    seconds = min(seconds * 2**min(attempt, 6), 1800)
    runtime.note(f"r5({n}) <= {bound} portfolio {attempt} workers={workers} seconds={seconds}")
    jobs = []
    try:
        for lane in range(workers):
            temporary = work / f"lane{lane}.partial"
            logfile = work / f"lane{lane}.log"
            if lrat_has_root(temporary):
                temporary.replace(proof)
                sync_directory(work)
                return "recovered an interrupted UNSAT trace"
            temporary.unlink(missing_ok=True)
            seed = attempt * workers + lane
            profile = PROFILES[(attempt + lane) % len(PROFILES)]
            args = [str(solver), "--lrat", "--binary=false", f"--seed={seed % 2000000000}",
                    *profile, "-t", str(seconds), str(cnf), str(temporary)]
            jobs.append((runtime.launch(args, logfile), temporary, logfile))

        completed = set()
        while len(completed) < len(jobs):
            runtime.guard()
            unsat = []
            for proc, temporary, logfile in jobs:
                code = proc.poll()
                if code is None or proc.pid in completed:
                    continue
                completed.add(proc.pid)
                if code == 10:
                    size = verify_sat(n, bound, logfile, work / "counterexample.txt")
                    return f"SAT with independently checked size {size}"
                if code == 20 and lrat_has_root(temporary):
                    unsat.append(temporary)
                elif code != 0:
                    runtime.note(f"solver lane exit={code}, see {logfile}", status=False)
            if unsat:
                min(unsat, key=lambda path: path.stat().st_size).replace(proof)
                sync_directory(work)
                return "UNSAT trace staged"
            if len(completed) < len(jobs):
                time.sleep(0.15)
        atomic_text(checkpoint, str(attempt + 1) + "\n")
        return "portfolio timed out"
    finally:
        runtime.stop_children([proc for proc, _, _ in jobs])


def compile_modules(runtime, work, limit):
    generated = work / "lean"
    manifest = json.loads((generated / "manifest.json").read_text())
    verified = 0
    for i, (name, declarations) in enumerate(manifest, 1):
        runtime.guard()
        source = generated / (name + ".lean")
        checked = generated / (name + ".checked")
        logfile = generated / (name + ".log")
        olean = source.with_suffix(".olean")
        if checked.is_file() and all(path.is_file() for path in
                                     (olean, olean.with_suffix(".olean.private"),
                                      olean.with_suffix(".olean.server"), logfile)):
            continue
        if limit and verified == limit:
            return None
        runtime.note(f"kernel module {i}/{len(manifest)} {name}")
        runtime.lean(source, logfile, search_paths=[generated])
        audit(logfile, declarations, subset_only=name.endswith("Certificate"))
        timing = logfile.read_text().splitlines()[-1]
        atomic_text(checked, timing + "\n")
        runtime.note(f"checked {name} {timing}", status=False)
        verified += 1
    return generated / (manifest[-1][0] + ".lean")


def check_known_lower(runtime, work):
    known = HERE / "Wave4CascadeCounterexamples.lean"
    log = work / "counterexamples.log"
    names = [f"Erdos142Kernel.r5_{n}_ge_{size}" for n, size in KNOWN_LOWER.items()]
    runtime.lean(known, log, write_olean=False)
    audit(log, names, full_only=True)
    for n, bound in TARGETS:
        if n in KNOWN_LOWER:
            runtime.note(f"r5({n}) <= {bound} contradicted by kernel-verified size {KNOWN_LOWER[n]}")


def run_cascade(runtime, root, args):
    runtime.guard()
    if args.smoke:
        targets = [(10, 8)]
    else:
        check_known_lower(runtime, root)
        targets = [(n, bound) for n, bound in TARGETS if n not in KNOWN_LOWER]
    for n, bound in targets:
        work = root / f"r5-{n}-{bound}"
        work.mkdir(exist_ok=True)
        if (work / "counterexample.txt").is_file():
            runtime.note(f"r5({n}) <= {bound} already contradicted, see {work / 'counterexample.txt'}")
            continue
        while True:
            result = solve(runtime, work, n, bound, args.workers, args.seconds)
            runtime.note(f"r5({n}) <= {bound} {result}")
            if result.startswith("SAT"):
                break
            if (work / "proof.lrat").is_file():
                if not (work / "lean/manifest.json").is_file():
                    runtime.note(f"independently trimming and sharding r5({n}) <= {bound}")
                    generator = [sys.executable, "-B", __file__, "--emit", str(work),
                                 str(n), str(bound), str(args.chunk_size), str(24 if args.smoke else 2048)]
                    logfile = work / "generation.log"
                    if runtime.run(generator, logfile):
                        raise RuntimeError(f"RUP sharding or independent validation failed, see {logfile}")
                    runtime.note(logfile.read_text().strip())
                if args.prepare:
                    runtime.note(f"prepared r5({n}) <= {bound}; kernel replay pending")
                    return
                theorem = compile_modules(runtime, work, args.verify_modules)
                if theorem is None:
                    runtime.note(f"paused after checking {args.verify_modules} new modules")
                    return
                runtime.note(f"r5({n}) <= {bound} kernel verified in {theorem}")
                break
            if args.once or args.smoke:
                if args.smoke:
                    raise RuntimeError("smoke control did not produce an UNSAT proof")
                return
    runtime.note("RUP smoke passed" if args.smoke else "offline RUP cascade finished")


def main():
    if len(sys.argv) == 7 and sys.argv[1] == "--emit":
        generate(Path(sys.argv[2]), *map(int, sys.argv[3:]))
        return 0
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--smoke", action="store_true", help="solve and replay an isolated n=10 control")
    parser.add_argument("--once", action="store_true", help="run one solver portfolio per unresolved bound")
    parser.add_argument("--prepare", action="store_true", help="stage a sharded proof for later kernel replay")
    parser.add_argument("--workers", type=int, choices=range(1, 5), default=4)
    parser.add_argument("--seconds", type=int, default=120, help="initial limit for each solver attempt")
    parser.add_argument("--chunk-size", type=int, default=768, help="RUP steps per Lean proof module")
    parser.add_argument("--verify-modules", type=int, default=0,
                        help="pause after this many new Lean modules, or 0 to finish")
    args = parser.parse_args()
    if args.seconds < 1 or not 1 <= args.chunk_size <= 1000:
        parser.error("expected seconds >= 1 and 1 <= chunk-size <= 1000")
    if args.verify_modules < 0:
        parser.error("expected a nonnegative module limit")
    if args.smoke and (args.prepare or args.verify_modules):
        parser.error("--smoke requires a complete kernel replay")
    if args.smoke:
        args.workers, args.seconds, args.chunk_size = 1, 2, 8
        root = Path(tempfile.mkdtemp(prefix="wave4-rup-smoke-", dir=HERE))
    else:
        root = HERE / "wave4-rup-work"
        root.mkdir(exist_ok=True)
    runtime = Runtime(HERE, HERE / "offline-wave4-rup.log", HERE / "offline-status.txt")
    with runtime.lock(HERE / ".offline-wave4-rup.lock"):
        try:
            runtime.note(f"starting {'smoke' if args.smoke else 'offline'} RUP in {root}")
            run_cascade(runtime, root, args)
        except Stop as error:
            runtime.note(f"stopped cleanly: {error}")
        except (OSError, RuntimeError, ValueError) as error:
            runtime.note(f"stopped: {error}")
            return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
