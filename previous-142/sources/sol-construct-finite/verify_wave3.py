#!/usr/bin/env python3
"""Rebuild the full Wave 3 delta and independently check witnesses and Lean output."""
import argparse
from ast import literal_eval
from collections import Counter
from hashlib import sha256
import re

from verify_generate import HERE, PARENT, Witness, verify

LIMITS = {4: (117, 240), 5: (117, 260), 6: (117, 240), 7: (60, 240), 8: (60, 240)}
WORK = HERE / "wave3-work"
CERTIFICATE = HERE / "Wave3LowerBounds.lean"
THEOREM = re.compile(
    r"^theorem lower_(\d+)_(\d+) : (\d+) ≤ "
    r"(?:Erdos142\.r|Set\.IsAPOfLengthFree\.maxCard) (\d+) (\d+) := by\n"
    r"((?:  [^\n]+\n)+)", re.MULTILINE
)
ALLOWED = "[propext, Classical.choice, Quot.sound]"
MARKER = "-- Generated bounds follow.\n"


def certified_banks():
    result = []
    for filename in ("NewLowerBounds.lean", "Wave2LowerBounds.lean"):
        path = HERE / filename
        source = path.read_text()
        rows = {}
        for match in THEOREM.finditer(source):
            k, n, size, goal_k, goal_n = map(int, match.groups()[:5])
            if (k, n) != (goal_k, goal_n) or (k, n) in rows:
                raise ValueError(f"misnamed or repeated theorem in {path.name}: {k=}, {n=}")
            body = match.group(6)
            direct = re.search(r"apply bound_of_certificate (\d+) (\d+) (\d+)", body)
            if direct:
                proof_k, proof_n, bits = map(int, direct.groups())
                if (proof_k, proof_n) != (k, n):
                    raise ValueError(f"incorrect certificate parameters in {filename}")
                sites = tuple(x for x in range(bits.bit_length()) if (bits >> x) & 1)
            else:
                older = re.search(r"exact lower_(\d+)_(\d+)\.trans", body)
                if not older:
                    raise ValueError(f"unrecognized certificate in {filename}: {k=}, {n=}")
                prior_k, prior_n = map(int, older.groups())
                if prior_k != k or prior_n >= n:
                    raise ValueError(f"nonmonotone proof in {filename}: {k=}, {n=}")
                sites = rows[k, prior_n]
            verify(Witness(n, sites), k, size=size)
            rows[k, n] = sites
        expected = len(re.findall(r"^theorem lower_", source, re.MULTILINE))
        if expected == 0 or len(rows) != expected:
            raise ValueError(f"failed to recover every theorem in {filename}")
        result.extend((k, sites, filename) for (k, _), sites in rows.items())
        print(f"Baseline {filename}: independently decoded and checked {len(rows)} statements.")
    points = tuple(map(int, (PARENT / "sym117-68.txt").read_text().split()))
    verify(Witness(117, points), 5, size=68)
    result.append((5, points, "prior 117 witness"))
    return result


def search_banks():
    result = []
    for path in sorted(WORK.glob("k[4-8]-*.txt")):
        k = int(path.name[1])
        count = 0
        for row in path.read_text().splitlines():
            n, size, *points = map(int, row.split())
            sites = tuple(points)
            verify(Witness(n, sites), k, size=size)
            result.append((k, sites, path.name))
            count += 1
        print(f"Search {path.name}: independently checked {count} witnesses.")
    for path in sorted(WORK.glob("focus-*-*.raw")):
        conflicts = Counter()
        for row in path.read_text().splitlines():
            n, size, bad, *points = map(int, row.split())
            sites = tuple(points)
            verify(Witness(n, sites), 5, conflicts=bad, size=size)
            conflicts[bad] += 1
            if not bad:
                result.append((5, sites, path.name))
        if conflicts:
            print(f"Focused search {path.name}: independently checked AP histogram {dict(sorted(conflicts.items()))}.")
    if {k for k, _, _ in result} != set(LIMITS):
        raise ValueError("missing at least one family of search witnesses")
    return result


def envelope(bank):
    """A translated contiguous window of a certified set is still progression-free."""
    hi = max(n for _, n in LIMITS.values())
    best = {k: [None] * (hi + 1) for k in LIMITS}
    for k, sites, source in sorted(set(bank)):
        family = best[k]
        for i, a in enumerate(sites):
            for j in range(i, len(sites)):
                span = sites[j] - a + 1
                length = j - i + 1
                if span <= hi and (family[span] is None or length > family[span][0]):
                    family[span] = (length, sites, i, j, source)
    for k, family in best.items():
        for n in range(1, hi + 1):
            smaller = best[k - 1][n] if k - 1 in best else None
            for previous in (family[n - 1], smaller):
                if previous and (family[n] is None or previous[0] > family[n][0]):
                    family[n] = previous
    return best


def compare_constructions():
    fields = ("quad_block_repaired", "quad_block_repaired_greedy", "behrend_shell",
              "behrend_shell_greedy", "rankin_annulus", "rankin_annulus_greedy")
    pattern = re.compile(
        r"k=(\d+) N=(\d+) baseline=\d+ seed=(\d+) best=(\d+) search=(\{.*?\}) sources=(\{.*?\})"
    )
    table = ["\t".join(("k", "N", *fields, "best_start", "best_after_tabu_lns",
                       "sat_models", "tabu_improvement", "lns_improvement")) + "\n"]
    rows = {}
    aliases = {
        "quad_block_after_ap_deletions": "quad_block_repaired",
        "quad_block_seed": "quad_block_repaired_greedy",
        "behrend_rankin_quadratic_shell": "behrend_shell",
        "behrend_rankin_seed": "behrend_shell_greedy",
    }
    for k in (7, 8):
        for tag in ("refined", "mixed", "broad"):
            path = WORK / f"k{k}-{tag}.log"
            if not path.exists():
                continue
            for match in pattern.finditer(path.read_text()):
                length, n, seed, best = map(int, match.groups()[:4])
                attempts, sources = (literal_eval(body) for body in match.groups()[4:])
                if length != k:
                    raise ValueError(f"unexpected search log family {path.name}")
                if tag == "broad":
                    if (k, n) not in rows:
                        continue
                    sources = {aliases.get(key, key): value for key, value in sources.items()}
                elif not all(key in sources for key in fields):
                    continue
                data = rows.setdefault((k, n), Counter())
                for key in fields:
                    if key in sources:
                        data[key] = max(data[key], sources[key])
                data["seed"] = max(data["seed"], seed)
                data["best"] = max(data["best"], best)
                data["SAT"] += attempts.get("SAT", 0)
                for key in ("tabu", "sat"):
                    if key in sources:
                        data[key] = max(data[key], sources[key])
    for (k, n), row in sorted(rows.items()):
        table.append("\t".join(map(str, (k, n, *(row[key] for key in fields), row["seed"],
                                        row["best"], row["SAT"], row.get("tabu", ""),
                                        row.get("sat", "")))) + "\n")
    if rows:
        (HERE / "wave3-search-comparison.tsv").write_text("".join(table))
        print(f"Compared the construction and search methods at {len(rows)} sampled (k,N) pairs.")


def checker_controls():
    controls = ((5, (1, 1, 2), 5), (5, (1, 6), 5), (5, (1, 2, 3, 4, 5), 5),
                (7, (2, 5, 8, 11, 14, 17, 20), 20), (8, (1, 2, 3, 4, 5, 6, 7, 8), 8))
    for k, points, n in controls:
        try:
            verify(Witness(n, points), k)
        except ValueError:
            continue
        raise RuntimeError(f"independent checker accepted invalid control {k=}, {n=}, {points=}")
    print("Negative controls passed for duplicates, out-of-range points, and nonzero-step APs.")


def generate():
    checker_controls()
    compare_constructions()
    bank = certified_banks()
    prior = envelope(bank)
    best = envelope(bank + search_banks())
    preamble, sep, _ = (HERE / "Wave2LowerBounds.lean").read_text().partition(MARKER)
    if not sep:
        raise ValueError("missing checker template")
    preamble = preamble.replace("Erdos142Wave2", "Erdos142Wave3")
    lean = [preamble, MARKER, "\n"]
    table = ["k\tN\tprevious\tnew\tdelta\tprevious_source\twitness_source\tlean_theorem\n"]
    witnesses = ["# k N cardinality   increasing list of integer points\n"]
    frontier = ["k\tN\tprevious\tbest\tdelta\n"]
    emitted = {}
    counts = Counter()
    for k, (lo, hi) in LIMITS.items():
        by_size = {}
        for n in range(lo, hi + 1):
            size_old = prior[k][n][0] if prior[k][n] else 0
            size, sites, i, j, source = best[k][n]
            frontier.append(f"{k}\t{n}\t{size_old}\t{size}\t{size - size_old}\n")
            if size <= size_old:
                continue
            name = f"lower_{k}_{n}"
            lean.append(f"theorem {name} : {size} ≤ Set.IsAPOfLengthFree.maxCard {k} {n} := by\n")
            if size in by_size:
                width, points, source = by_size[size]
                lean.append(f"  exact lower_{k}_{width}.trans (r_mono {k} {width} {n} (by decide +kernel))\n\n")
            else:
                points = tuple(x - sites[i] + 1 for x in sites[i:j + 1])
                bits = sum(1 << x for x in points)
                lean.append(f"  apply bound_of_certificate {k} {n} {bits}\n"
                            "  all_goals decide +kernel\n\n")
                by_size[size] = (n, points, source)
            previous_source = prior[k][n][-1] if prior[k][n] else "none"
            table.append(f"{k}\t{n}\t{size_old}\t{size}\t{size - size_old}\t{previous_source}"
                         f"\t{source}\tErdos142Wave3.{name}\n")
            witnesses.append(f"{k} {n} {size} " + " ".join(map(str, points)) + "\n")
            emitted[k, n] = size
            counts[k] += 1
    lean.append("end Erdos142Wave3\n\n")
    lean.extend(f"#print axioms Erdos142Wave3.lower_{k}_{n}\n" for k, n in emitted)
    for path, content in (
        (CERTIFICATE, lean), (HERE / "wave3-improvements.tsv", table),
        (HERE / "wave3-witnesses.txt", witnesses), (HERE / "wave3-frontier.tsv", frontier),
    ):
        path.write_text("".join(content))
    confirmed = set()
    for row in (HERE / "wave3-witnesses.txt").read_text().splitlines()[1:]:
        k, n, size, *points = map(int, row.split())
        if (k, n) in confirmed or emitted[k, n] != size:
            raise ValueError(f"wrong exported record at {k=}, {n=}")
        aps = verify(Witness(n, tuple(points)), k, size=size)
        confirmed.add((k, n))
        print(f"k={k} N={n}: range=1..{n}, distinct={size}, {k}-APs={len(aps)}, "
              f"witness={points[0]}..{points[-1]}")
    cert_rows = {(int(m[1]), int(m[2])): int(m[3]) for m in THEOREM.finditer(CERTIFICATE.read_text())}
    if confirmed != emitted.keys() or cert_rows != emitted:
        raise ValueError("different theorem, witness, or delta coverage")
    print(f"Verified {len(emitted)} strictly new bounds, by progression length: {dict(counts)}.")
    print(f"Wave3LowerBounds.lean SHA-256 {sha256(CERTIFICATE.read_bytes()).hexdigest()}")


def check_axioms():
    proof = CERTIFICATE.read_text()
    expected = set(re.findall(r"^#print axioms (Erdos142Wave3\.lower_\d+_\d+)$", proof, re.MULTILINE))
    lines = (HERE / "wave3-lean.log").read_text().splitlines()
    pattern = re.compile(r"'(Erdos142Wave3\.lower_\d+_\d+)' depends on axioms: " + re.escape(ALLOWED))
    found = set()
    for line in lines:
        match = pattern.fullmatch(line)
        if not match or match[1] in found:
            raise ValueError(f"unexpected Lean output: {line}")
        found.add(match[1])
    if not expected or expected != found:
        raise ValueError("unexpected axiom report coverage")
    print(f"Lean reported {ALLOWED} for all {len(found)} Wave 3 theorems.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--axioms", action="store_true")
    if parser.parse_args().axioms:
        check_axioms()
    else:
        generate()
