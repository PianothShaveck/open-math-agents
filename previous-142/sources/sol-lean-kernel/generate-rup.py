#!/usr/bin/env python3
"""Convert a DIMACS formula and a textual RUP-only LRAT trace into Lean data.

The Lean checker independently checks every emitted hint and the final empty
clause. Its caller checks that the initial clauses equal the formal encoding.
"""

import argparse
from pathlib import Path


def read_cnf(path):
    clauses = []
    with path.open() as source:
        for line in source:
            fields = line.split()
            if not fields or fields[0] in {"c", "p"}:
                continue
            lits = [int(field) for field in fields]
            if lits[-1] != 0 or 0 in lits[:-1]:
                raise ValueError("expected one zero-terminated DIMACS clause per line")
            clauses.append(lits[:-1])
    return clauses


def read_rup(path, initial_count):
    steps = {}
    last = initial_count
    with path.open() as source:
        for line in source:
            fields = line.split()
            if not fields or fields[0] == "c" or fields[1] == "d":
                continue
            index = int(fields[0])
            clause_end = fields.index("0")
            clause = [int(field) for field in fields[1:clause_end]]
            hints = [int(field) for field in fields[clause_end + 1:-1]]
            if index <= last or fields[-1] != "0" or any(not 0 < j < index for j in hints):
                raise ValueError(f"invalid ordered RUP step {index}")
            steps[index] = (clause, hints)
            last = index
            if not clause:
                return last, steps
    raise ValueError("no empty clause found")


def trim(initial, root, steps):
    used = set()
    pending = [root]
    while pending:
        index = pending.pop()
        if index not in used and index > len(initial):
            used.add(index)
            pending.extend(steps[index][1])
    renumber = {index: index - 1 for index in range(1, len(initial) + 1)}
    renumber.update({index: i for i, index in enumerate(sorted(used), len(initial))})
    clauses = initial + [steps[index][0] for index in sorted(used)]
    hints = [[renumber[j] for j in steps[index][1]] for index in sorted(used)]
    return clauses, hints


def check_trace(clauses, hints):
    start = len(clauses) - len(hints)
    for index, steps in enumerate(hints, start):
        false_lits = set(clauses[index])
        for j in steps:
            remaining = [lit for lit in clauses[j] if lit not in false_lits]
            if not remaining:
                break
            if len(remaining) != 1:
                raise ValueError(f"nonunit clause {j} in step {index}")
            false_lits.add(-remaining[0])
        else:
            raise ValueError(f"no conflict in step {index}")


def render_list(values):
    return "[" + ", ".join(map(str, values)) + "]"


def render_clause(clause):
    return render_list(f"({abs(lit) - 1}, {'true' if lit > 0 else 'false'})" for lit in clause)


def write_database(out, clauses):
    def emit(start, end, name):
        if end - start <= 8:
            parts = [
                f"bif i == {i} then {render_clause(clauses[i])}"
                for i in range(start, end)
            ]
            body = " else\n  ".join(parts + ["[]"])
        else:
            mid = (start + end) // 2
            emit(start, mid, name + "L")
            emit(mid, end, name + "R")
            body = f"bif i.blt {mid} then {name}L i else {name}R i"
        out.write(f"noncomputable def {name} (i : Nat) : Clause :=\n  {body}\n\n")

    emit(0, len(clauses), "database")


def write_header(out, name, dependency):
    out.write(f"""module

public import {dependency}

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.{name}

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

""")

def write_blocks(out, start, hints, block_size):
    for offset in range(0, len(hints), block_size):
        block = hints[offset:offset + block_size]
        lo = start + offset
        hi = lo + len(block)
        out.write(f"private theorem block{lo} {{env : Nat → Bool}}\n"
                  f"    (prior : PrefixSat database env {lo}) : PrefixSat database env {hi} :=\n"
                  f"  Rup.checkBlock_sound prior\n    [\n")
        for i, step in enumerate(block):
            out.write("      " + render_list(step) + ("," if i + 1 < len(block) else "") + "\n")
        out.write("    ] (by decide +kernel)\n\n")
    end = start + len(hints)
    starts = list(range(start, end, block_size))
    group_size = 32
    groups = []
    for offset in range(0, len(starts), group_size):
        group = starts[offset:offset + group_size]
        lo = group[0]
        hi = min(group[-1] + block_size, end)
        groups.append(lo)
        proof = "".join(f"block{j} (" for j in reversed(group)) + "prior" + ")" * len(group)
        out.write(f"private theorem blocks{lo} {{env : Nat → Bool}}\n"
                  f"    (prior : PrefixSat database env {lo}) : PrefixSat database env {hi} :=\n"
                  f"  {proof}\n\n")

    return groups


def write_group_chain(out, groups):
    for i, lo in enumerate(groups, 1):
        prior = f"pref{i - 1}" if i > 1 else "pref"
        out.write(f"  have pref{i} := blocks{lo} {prior}\n")
    out.write(f"  exact pref{len(groups)}\n\n")


def write_first_part(out, name, clauses, start, hints, block_size):
    write_header(out, name, "Rup")
    write_database(out, clauses)
    groups = write_blocks(out, start, hints, block_size)
    end = start + len(hints)
    out.write(f"theorem firstPart {{env : Nat → Bool}}\n"
              f"    (pref : PrefixSat database env {start}) : PrefixSat database env {end} := by\n")
    write_group_chain(out, groups)
    out.write(f"end Erdos142Kernel.{name}\n\n"
              f"#print axioms Erdos142Kernel.{name}.firstPart\n")


def write_certificate(out, name, clauses, hints, block_size, core=None, split=0):
    start = len(clauses) - len(hints)
    last = len(clauses) - 1
    write_header(out, name, core or "Rup")
    if core is None:
        write_database(out, clauses)
    groups = write_blocks(out, start + split, hints[split:], block_size)

    out.write(f"theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = {start})\n"
              "    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by\n"
              f"  apply Rup.refute (db := database) (idx := {last}) (by decide +kernel)\n"
              "  intro env sat\n"
              f"  have input : PrefixSat database env {start} := by\n"
              "    rw [← h]\n"
              "    exact Rup.inputs_of_cnf matching sat\n")
    out.write("  have pref := firstPart input\n" if core else "  have pref := input\n")
    write_group_chain(out, groups)
    out.write(f"end Erdos142Kernel.{name}\n\n"
              f"#print axioms Erdos142Kernel.{name}.unsat\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("cnf", type=Path)
    parser.add_argument("lrat", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--block-size", type=int, default=8)
    parser.add_argument("--split-at", type=int, metavar="STEP",
                        help="check the first STEP RUP steps in a separate Core module")
    args = parser.parse_args()
    if args.block_size < 1:
        parser.error("expected a positive --block-size")

    initial = read_cnf(args.cnf)
    root, steps = read_rup(args.lrat, len(initial))
    clauses, hints = trim(initial, root, steps)
    check_trace(clauses, hints)
    split = args.split_at if args.split_at is not None else 0
    core = None
    if args.split_at is not None:
        if not 0 < split < len(hints):
            parser.error("expected --split-at strictly between zero and the number of RUP steps")
        core = args.output.stem + "Core"
        with args.output.with_name(core + ".lean").open("w") as out:
            write_first_part(out, args.output.stem, clauses, len(initial), hints[:split],
                             args.block_size)
    with args.output.open("w") as out:
        write_certificate(out, args.output.stem, clauses, hints, args.block_size, core, split)
    print(f"{args.output}: {len(initial)} input clauses, {len(hints)} RUP steps, "
          f"{sum(map(len, hints))} hints")


if __name__ == "__main__":
    main()
