#!/usr/bin/env python3
"""Trim textual RUP traces and replay them in bounded-size Lean modules."""
import argparse
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path

spec = spec_from_file_location("rup", Path(__file__).with_name("generate-rup.py"))
rup = module_from_spec(spec)
spec.loader.exec_module(rup)


def read_trimmed(cnf, lrat):
    initial = rup.read_cnf(cnf)
    root, steps = rup.read_rup(lrat, len(initial))
    clauses, hints = rup.trim(initial, root, steps)
    rup.check_trace(clauses, hints)
    return clauses, hints


def write_certificate(mod, clauses, hints, chunk_size):
    name = mod.stem
    start = len(clauses) - len(hints)
    dependency = f"{name}Data"
    with mod.with_name(dependency + ".lean").open("w") as out:
        rup.write_header(out, name, "Rup")
        rup.write_database(out, clauses)
        out.write(f"end Erdos142Kernel.{name}\n")

    chunks = []
    for i in range(0, len(hints), chunk_size):
        chunk = hints[i:i + chunk_size]
        lo = start + i
        hi = lo + len(chunk)
        part = f"{name}Part{len(chunks) + 1}"
        with mod.with_name(part + ".lean").open("w") as out:
            rup.write_header(out, name, dependency)
            groups = rup.write_blocks(out, lo, chunk, 8)
            out.write(f"theorem through{hi} {{env : Nat → Bool}}\n"
                      f"    (pref : PrefixSat database env {lo}) : "
                      f"PrefixSat database env {hi} := by\n")
            rup.write_group_chain(out, groups)
            out.write(f"end Erdos142Kernel.{name}\n")
        chunks.append((part, hi))

    with mod.open("w") as out:
        rup.write_header(out, name, dependency)
        exports = "".join(f"import {part}\n" for part, _ in chunks)
        out.write(f"theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = {start})\n"
                  "    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by\n"
                  f"  apply Rup.refute (db := database) (idx := {len(clauses)-1}) "
                  "(by decide +kernel)\n"
                  "  intro env sat\n"
                  f"  have pref0 : PrefixSat database env {start} := by\n"
                  "    rw [← h]\n"
                  "    exact Rup.inputs_of_cnf matching sat\n")
        for i, (_, hi) in enumerate(chunks, 1):
            out.write(f"  have pref{i} := through{hi} pref{i - 1}\n")
        out.write(f"  exact pref{len(chunks)}\n\nend Erdos142Kernel.{name}\n")
    body = mod.read_text().replace(f"public import {dependency}\n",
                                   f"public import {dependency}\n{exports}", 1)
    mod.write_text(body)
    print(" ".join([dependency, *(part for part, _ in chunks), name]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("cnf", type=Path)
    parser.add_argument("lrat", type=Path)
    parser.add_argument("output", type=Path, nargs="?")
    parser.add_argument("--chunk-size", type=int, default=1000)
    args = parser.parse_args()
    if args.chunk_size < 1:
        parser.error("expected a positive chunk size")
    clauses, hints = read_trimmed(args.cnf, args.lrat)
    print(f"{len(clauses)-len(hints)} input clauses; {len(hints)} RUP steps; "
          f"{sum(map(len, hints))} hints")
    if args.output:
        write_certificate(args.output, clauses, hints, args.chunk_size)


if __name__ == "__main__":
    main()
