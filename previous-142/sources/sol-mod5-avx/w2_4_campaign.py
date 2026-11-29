#!/usr/bin/env python3
"""Inventory and resumable residue-profile campaign for Erdos Problem 142."""
import argparse
import csv
from itertools import product
import json
import os
from pathlib import Path
import resource
import subprocess

from verify import witness

ROOT = Path(__file__).resolve().parent
LOWER = (7, 9, 9, 7, 8)
UPPER = (16, 17, 17, 16, 16)
FIELDS = (
    "index", "c0", "c1", "c2", "c3", "c4", "sparse", "backend", "pairs",
    "pairs_pass", "triples", "triples_pass", "setup_seconds", "search_seconds",
    "wall_seconds", "max_rss_kib", "hits", "log",
)


def reflect(profile):
    return (*reversed(profile[:4]), profile[4])


def profile_key(p):
    edge = min(p[0], p[3])
    center = min(p[1], p[2])
    # Interleave minimum occupancies in the requested residue order.
    ranks = (3 * (edge - 7), 3 * (p[4] - 8) + 1, 3 * (center - 9) + 2)
    return min(ranks), sorted(ranks), p


def inventory():
    profiles = {
        p for p in product(*(range(lo, hi + 1) for lo, hi in zip(LOWER, UPPER)))
        if sum(p) == 69
    }
    assert all(reflect(p) in profiles for p in profiles)
    unique = sorted((p for p in profiles if p <= reflect(p)), key=profile_key)
    fixed = sum(p == reflect(p) for p in profiles)
    # Substitute s_r = cap_r - c_r and count the target by convolution.
    # The total deficit is 13, and any fixed profile has an even paired deficit.
    coefficients = [1]
    for lo, hi in zip(LOWER, UPPER):
        following = [0] * (len(coefficients) + hi - lo)
        for degree, count in enumerate(coefficients):
            for deficit in range(hi - lo + 1):
                following[degree + deficit] += count
        coefficients = following
    deficit = sum(UPPER) - 69
    fixed_check = sum(
        0 <= deficit - 2 * (edge + center) <= UPPER[4] - LOWER[4]
        for edge in range(UPPER[0] - LOWER[0] + 1)
        for center in range(UPPER[1] - LOWER[1] + 1)
    )
    assert fixed == fixed_check
    assert len(profiles) == coefficients[deficit]
    assert len(unique) == (coefficients[deficit] + fixed_check) // 2
    return profiles, unique, fixed


def campaign_choice(p):
    edge = min(p[0], p[3])
    center = min(p[1], p[2])
    choices = (
        (3 * (edge - 7), 0 if p[0] <= p[3] else 3),
        (3 * (p[4] - 8) + 1, 4),
        (3 * (center - 9) + 2, 1 if p[1] <= p[2] else 2),
    )
    return min(choices)[1]


def write_inventory(unique):
    with (ROOT / "w2-4-inventory.tsv").open("w") as file:
        writer = csv.writer(file, delimiter="\t", lineterminator="\n")
        writer.writerow(("index", "c0", "c1", "c2", "c3", "c4", "sparse", "orbit_size"))
        for index, p in enumerate(unique, 1):
            writer.writerow((index, *p, campaign_choice(p), 1 if reflect(p) == p else 2))


def verify_hit(line, profile, out):
    points = [int(value) for value in line.split()[1:]]
    if witness(117, 69, points, "windows") != profile:
        raise ValueError("witness does not have the requested profile")
    out.write_text(" ".join(map(str, sorted(points))) + "\n")
    print(f"Verified 69-point witness: {out}\n{out.read_text().strip()}", flush=True)


def limit_memory():
    resource.setrlimit(resource.RLIMIT_AS, (921_600 * 1024, 921_600 * 1024))


def run_profile(index, p, solver, matching, log_dir):
    sparse = campaign_choice(p)
    backend = solver + (" --matching" if matching else "")
    base = f"{index:04d}-" + "-".join(map(str, p))
    log = log_dir / f"{base}.log"
    if log.exists():
        suffix = 1
        previous = log.with_suffix(f".attempt-{suffix}.log")
        while previous.exists():
            suffix += 1
            previous = log.with_suffix(f".attempt-{suffix}.log")
        log.rename(previous)
    cmd = [
        "/usr/bin/time", "-f", "time %e rss %M", str(ROOT / solver),
        "117", "69", str(sparse), str(p[sparse]), "windows",
        "--profile", *map(str, p),
    ]
    if matching:
        cmd.append("--matching")
    env = {**os.environ, "OMP_NUM_THREADS": "10", "OMP_THREAD_LIMIT": "10"}
    result, elapsed, summary_hits, witness_count = None, None, None, 0
    print(f"{index:04d} {' '.join(map(str, p))} sparse {sparse}", flush=True)
    with log.open("w", buffering=1) as out:
        out.write(" ".join(cmd) + "\n")
        with subprocess.Popen(
            cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
            env=env, preexec_fn=limit_memory, cwd=ROOT,
        ) as proc:
            for line in proc.stdout:
                out.write(line)
                if line.startswith("witness "):
                    verify_hit(line, p, log_dir / f"{base}.witness.txt")
                    witness_count += 1
                if line.startswith("profile "):
                    label, *entries = line.strip().split(" | ")
                    if tuple(map(int, label.split()[1:])) != p:
                        raise ValueError("solver reported a different profile")
                    result = dict(item.rsplit(" ", 1) for item in entries)
                if line.startswith("summary profiles 1/1 | hits "):
                    summary_hits = int(line.split()[-1])
                if line.startswith("time "):
                    elapsed = line.split()
            if proc.wait() != 0 or result is None or elapsed is None or summary_hits is None:
                raise RuntimeError(f"solver did not complete: {log}")
    if int(result["hits"]) != summary_hits:
        raise ValueError(f"summary and profile hit counts disagree: {log}")
    if bool(summary_hits) != bool(witness_count):
        raise ValueError(f"hit and verified witness counts disagree: {log}")
    return (
        index, *p, sparse, backend, *(result[k] for k in (
            "pairs", "pairs pass", "triples", "triples pass", "setup", "seconds",
        )), elapsed[1], elapsed[3], result["hits"], log.relative_to(ROOT),
    )


def campaign(unique, solver, matching, first, last, stop):
    import fcntl

    log_dir = ROOT / "w2-4-profile-logs"
    log_dir.mkdir(exist_ok=True)
    path = ROOT / "w2-4-exhaustion.tsv"
    with path.open("a+", newline="", buffering=1) as out:
        fcntl.flock(out, fcntl.LOCK_EX | fcntl.LOCK_NB)
        out.seek(0)
        rows = list(csv.DictReader(out, delimiter="\t"))
        done = {int(row["index"]) for row in rows}
        if len(done) != len(rows):
            raise ValueError("duplicate indices in exhaustion TSV")
        for row in rows:
            index = int(row["index"])
            recorded = tuple(int(row[f"c{i}"]) for i in range(5))
            if not 1 <= index <= len(unique) or unique[index - 1] != recorded:
                raise ValueError("exhaustion TSV does not match the current inventory")
        if any(int(row["hits"]) > 0 for row in rows):
            raise RuntimeError("campaign already found a verified witness")
        writer = csv.writer(out, delimiter="\t", lineterminator="\n")
        if out.tell() == 0:
            writer.writerow(FIELDS)
        for index, p in enumerate(unique, 1):
            if index not in done and first <= index <= last:
                row = run_profile(index, p, solver, matching, log_dir)
                writer.writerow(row)
                os.fsync(out.fileno())
                if int(row[FIELDS.index("hits")]) or (stop is not None and stop.exists()):
                    break


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("inventory", "run", "status"))
    parser.add_argument("--solver", default="residue_v3")
    parser.add_argument("--stop-after-profile", type=Path)
    parser.add_argument("--matching", action="store_true")
    parser.add_argument("--first", type=int, default=1)
    parser.add_argument("--last", type=int)
    args = parser.parse_args()
    full, unique, fixed = inventory()
    if args.action == "inventory":
        write_inventory(unique)
        print((ROOT / "w2-4-inventory.tsv").read_text(), end="")
        print(f"{len(full)} profiles, {len(unique)} reflection representatives, {fixed} fixed")
    elif args.action == "run":
        campaign(unique, args.solver, args.matching, args.first, args.last or len(unique),
                 args.stop_after_profile)
    else:
        path = ROOT / "w2-4-exhaustion.tsv"
        rows = list(csv.DictReader(path.open(), delimiter="\t")) if path.exists() else []
        totals = {
            "all_profiles": len(full), "reflection_unique": len(unique), "reflection_fixed": fixed,
            "completed": len(rows), "cleared": sum(int(r["hits"]) == 0 for r in rows),
            "cleared_with_reflections": sum(
                1 if reflect(p) == p else 2
                for p in (tuple(int(r[f"c{i}"]) for i in range(5)) for r in rows if not int(r["hits"]))
            ),
            "pending": len(unique) - len(rows),
            "triples": sum(int(r["triples"]) for r in rows),
            "search_seconds": round(sum(float(r["search_seconds"]) for r in rows), 6),
            "wall_seconds": round(sum(float(r["wall_seconds"]) for r in rows), 2),
            "max_rss_kib": max((int(r["max_rss_kib"]) for r in rows), default=0),
            "hits": sum(int(r["hits"]) for r in rows),
        }
        print(json.dumps(totals, indent=2))


if __name__ == "__main__":
    main()
