#!/usr/bin/env python3
"""Hunt for AP-free sets and certify independently checked Wave 4 records."""

import argparse
from bisect import bisect_right
from collections import defaultdict
from dataclasses import dataclass
import json
from pathlib import Path
import random
import re
import sys
import tempfile
import time

from wave4_runtime import Runtime, Stop, atomic_text, audit


HERE = Path(__file__).resolve().parent
FRONTIER = [(5, 117, 69), (4, 143, 59), (6, 148, 96), (6, 149, 96),
            (3, 212, 44), (3, 213, 44), (3, 214, 44)]
SWEEP_START = {3: 261, 4: 144, 5: 169, 6: 150, 7: 60, 8: 60}
# Each row is (width, size), including both ends of the supplied public ranges.
PUBLIC = {3: [(211, 43), (261, 50), (263, 51), (268, 52)],
          4: [(142, 58), (144, 59), (217, 80)],
          5: [(116, 68), (169, 97), (194, 112)],
          6: [(147, 95), (150, 96), (179, 111)]}
CONTROLS = [(5, 116, 68), (4, 142, 58), (6, 147, 95)]
THEOREM = re.compile(r"^theorem lower_(\d+)_(\d+) : (\d+) ≤ "
                     r"(?:Erdos142\.r|Set\.IsAPOfLengthFree\.maxCard) (\d+) (\d+) := by\n"
                     r"((?:  [^\n]+\n)+)", re.M)
DIRECT = re.compile(r"apply bound_of_certificate (\d+) (\d+) (\d+)")
RECORD_HEADER = "k\tN\tsize\tpoints\n"


@dataclass(frozen=True)
class Witness:
    k: int
    n: int
    points: tuple[int, ...]

    @property
    def size(self):
        return len(self.points)

    def checked(self, expected=None):
        if not self.points or tuple(sorted(set(self.points))) != self.points:
            raise ValueError("empty, duplicate, or unsorted witness")
        if self.points[0] < 1 or self.points[-1] > self.n:
            raise ValueError("witness point outside the interval")
        if expected is not None and self.size != expected:
            raise ValueError(f"expected {expected} points, got {self.size}")
        sites = set(self.points)
        for start in self.points:
            for stop in self.points:
                gap = stop - start
                if gap <= 0 or gap % (self.k - 1):
                    continue
                d = gap // (self.k - 1)
                if all(start + j*d in sites for j in range(1, self.k - 1)):
                    raise ValueError(f"{self.k}-AP at {start} with difference {d}")
        return self

    def row(self):
        return f"{self.k}\t{self.n}\t{self.size}\t{' '.join(map(str, self.points))}\n"

    def signature(self):
        forward = tuple(x - self.points[0] for x in self.points)
        reverse = tuple(self.points[-1] - x for x in reversed(self.points))
        return self.k, self.n, min(forward, reverse)


def decode_mask(mask):
    return tuple(i for i in range(1, mask.bit_length()) if (mask >> i) & 1)


class Baselines:
    def __init__(self):
        self.certified = defaultdict(dict)
        self.seeds = defaultdict(set)
        for name in ("NewLowerBounds.lean", "Wave2LowerBounds.lean", "Wave3LowerBounds.lean"):
            source = (HERE / name).read_text()
            rows = THEOREM.findall(source)
            if not rows or len(rows) != source.count("theorem lower_"):
                raise ValueError(f"incomplete certified baseline parse in {name}")
            for k, n, size, goal_k, goal_n, proof in rows:
                k, n, size = int(k), int(n), int(size)
                if (k, n) != (int(goal_k), int(goal_n)):
                    raise ValueError(f"inconsistent theorem in {name}")
                self.certified[k][n] = max(size, self.certified[k].get(n, 0))
                if match := DIRECT.search(proof):
                    if (int(match[1]), int(match[2])) != (k, n):
                        raise ValueError(f"inconsistent direct certificate in {name}")
                    self.seeds[k].add(decode_mask(int(match[3])))
        self.seeds[5].add(tuple(map(int, (HERE.parent / "witness116.txt").read_text().split())))
        for name in ("wave2-witnesses.txt", "wave3-witnesses.txt", "wave4-public-seeds.txt"):
            path = HERE / name
            if not path.exists() and name == "wave4-public-seeds.txt":
                continue
            for line in path.read_text().splitlines():
                if not line or line.startswith("#"):
                    continue
                k, n, size, *points = map(int, line.split())
                if len(points) != size or not points or points[-1] > n:
                    raise ValueError(f"malformed seed row in {name}")
                self.seeds[k].add(tuple(points))

    def local_floor(self, k, n):
        if k <= 4:
            # A ternary digit set with zero-based digits 0 and 1 excludes 3-APs.
            ternary = sum(all(x // scale % 3 != 2 for scale in (1, 3, 9, 27, 81, 243))
                          for x in range(n))
        else:
            ternary = 0
        anchors = [size for family, rows in self.certified.items() if family <= k
                   for width, size in rows.items() if width <= n]
        return max([ternary, *anchors])

    def public_floor(self, k, n):
        return max((size for family, rows in PUBLIC.items() if family <= k
                    for width, size in rows if width <= n), default=0)

    def public_bar(self, k, n):
        published = self.public_floor(k, n)
        if k in (4, 5, 6):
            left, right = PUBLIC[k][-2:]
            if left[0] < n < right[0]:
                # Only the endpoints are available for this band. Its terminal
                # size is a conservative comparison for interior public values.
                published = max(published, right[1])
        return published

    def bank(self, k, n, target, tick, records):
        def capacity(points):
            return max(bisect_right(points, x + n - 1, lo=i) - i for i, x in enumerate(points))

        def rank(points):
            span = points[-1] - points[0] + 1
            return abs(target - capacity(points)), abs(n - span), points

        same = set(self.seeds[k])
        same.update(record.points for record in records if record.k == k)
        any_smaller = set().union(*(self.seeds[j] for j in range(3, k)))
        any_smaller.update(record.points for record in records if record.k < k)
        if k == 3:
            for omitted in range(3):
                same.add(tuple(x + 1 for x in range(min(n, 243))
                               if all(x // scale % 3 != omitted for scale in (1, 3, 9, 27, 81))))
        sorted_same = sorted(same, key=rank)
        ranked = sorted_same[:24] + sorted(any_smaller, key=rank)[:4]
        if len(sorted_same) > 24:
            ranked += random.Random(tick).sample(sorted_same[24:], min(8, len(sorted_same) - 24))
        # Include the best fitting window of each wider witness alongside the original.
        expanded = []
        for points in ranked:
            if points[-1] - points[0] + 1 > n:
                i, end = max(((i, bisect_right(points, a+n-1, lo=i))
                              for i, a in enumerate(points)), key=lambda pair: pair[1] - pair[0])
                expanded.append(points[i:end])
            expanded.append(points)
        return list(dict.fromkeys(expanded))

    def control_seed(self, k, n, target):
        eligible = sorted(p for p in self.seeds[k] if p[-1] <= n and len(p) == target)
        if not eligible:
            raise ValueError(f"missing positive control {(k, n, target)}")
        return Witness(k, n, eligible[0]).checked(target)


def perturbed_control(witness):
    points = set(witness.points)
    for drop in reversed(witness.points[1:-1]):
        for add in range(witness.n, 1, -1):
            if add in points:
                continue
            perturbed = tuple(sorted(points - {drop} | {add}))
            try:
                Witness(witness.k, witness.n, perturbed).checked(witness.size)
            except ValueError as error:
                if "-AP at" not in str(error):
                    raise
                return perturbed
    raise ValueError(f"unable to perturb control {witness.k}, {witness.n}")


def read_records(path):
    if not path.is_file():
        atomic_text(path, RECORD_HEADER)
    header, *rows = path.read_text().splitlines()
    if header != RECORD_HEADER.strip():
        raise ValueError(f"bad records header in {path}")
    records = []
    seen = set()
    for line in rows:
        k, n, size, points = line.split("\t")
        witness = Witness(int(k), int(n), tuple(map(int, points.split()))).checked(int(size))
        if witness.signature() in seen:
            raise ValueError(f"duplicate witness in {path}")
        seen.add(witness.signature())
        records.append(witness)
    return records


def certify(runtime, directory, records, first):
    prefix = (HERE / "Wave3LowerBounds.lean").read_text().split("-- Generated bounds follow.", 1)[0]
    source = directory / f"Wave4AutoBounds_{first + 1:06d}.lean"
    namespace = f"Erdos142{source.stem}"
    prefix = prefix.replace("namespace Erdos142Wave3", f"namespace {namespace}", 1)
    proof = [prefix]
    names = []
    for index, witness in enumerate(records, first + 1):
        k, n, size = witness.k, witness.n, witness.size
        mask = sum(1 << x for x in witness.points)
        name = f"lower_{k}_{n}_{size}_{index}"
        names.append(f"{namespace}.{name}")
        proof.append(f"theorem {name} : {size} ≤ Set.IsAPOfLengthFree.maxCard {k} {n} := by\n"
                     f"  apply bound_of_certificate {k} {n} {mask}\n"
                     f"  all_goals decide +kernel\n\n")
    proof.append(f"end {namespace}\n\n")
    proof.extend(f"#print axioms {name}\n" for name in names)
    atomic_text(source, "".join(proof))
    logfile = source.with_suffix(".log")
    runtime.lean(source, logfile)
    audit(logfile, names)
    runtime.note(f"kernel checked {len(names)} witnesses in {source.name} "
                 f"{logfile.read_text().splitlines()[-1]}")


def run_search(runtime, directory, k, n, target, seconds, threads, seed, bank):
    candidate = directory / "candidate.txt"
    if not candidate.is_file():
        seedfile = directory / "seeds.txt"
        if bank:
            atomic_text(seedfile, "".join(" ".join(map(str, row)) + "\n" for row in bank))
        command = [str(HERE / "construct_wave4"), *map(str, (k, n, target, seconds, threads, seed)),
                   str(candidate), str(seedfile) if bank else "-"]
        log = directory / "search.log"
        if runtime.run(command, log, timeout=seconds + 15):
            raise RuntimeError(f"native search failed, see {log}")
        summary = log.read_text().splitlines()[-1]
        runtime.note(summary, status=False)
    if candidate.is_file():
        return Witness(k, n, tuple(map(int, candidate.read_text().split()))).checked(target)
    return None


def sweep_jobs():
    families = {k: list(range(start, 281)) for k, start in SWEEP_START.items()}
    # Outside the public bands, visit the full range while alternating AP lengths.
    return [(k, values[i]) for i in range(max(map(len, families.values())))
            for k, values in families.items() if i < len(values)]


def run_hunt(runtime, root, args):
    bank = Baselines()
    record_path = HERE / "wave4-records.tsv"
    records = read_records(record_path)
    candidate_path = root / "interior-candidates.tsv"
    candidates = read_records(candidate_path)
    cursor_file = root / "cursor.json"
    cert_file = root / "certified-count"
    cursor = json.loads(cursor_file.read_text()) if cursor_file.is_file() else {"frontier": 0, "sweep": 0}
    certified = int(cert_file.read_text()) if cert_file.is_file() else 0
    if not 0 <= certified <= len(records):
        raise ValueError("certificate checkpoint exceeds the record count")

    def flush():
        nonlocal certified
        while certified < len(records):
            runtime.guard()
            end = min(certified + 16, len(records))
            certify(runtime, HERE, records[certified:end], certified)
            atomic_text(cert_file, str(end) + "\n")
            certified = end

    flush()
    sweeps = sweep_jobs()
    last_flush = time.monotonic()
    completed = 0
    while True:
        runtime.guard()
        tick = cursor["frontier"] + cursor["sweep"]
        kind = "frontier" if tick % 4 == 0 else "sweep"
        job = cursor[kind]
        if kind == "frontier":
            k, n, minimum = FRONTIER[job % len(FRONTIER)]
            public_bar = minimum - 1
        else:
            sweep_index = job % len(sweeps)
            k, n = sweeps[sweep_index]
            public_bar = bank.public_bar(k, n)
            exploratory = (job // len(sweeps) + sweep_index) % 2 == 0
            minimum = (bank.public_floor(k, n) if exploratory else public_bar) + 1
        own = max((w.size for w in (*records, *candidates) if w.k <= k and w.n <= n), default=0)
        target = max(minimum, bank.local_floor(k, n) + 1, own + 1)
        directory = root / "current"
        directory.mkdir(exist_ok=True)
        inflight = directory / "job.json"
        saved = json.loads(inflight.read_text()) if inflight.is_file() else None
        current = [tick, k, n, target]
        if saved is not None and saved[0] != tick:
            (directory / "candidate.txt").unlink(missing_ok=True)
            saved = None
        if saved is None:
            (directory / "candidate.txt").unlink(missing_ok=True)
            atomic_text(inflight, json.dumps(current) + "\n")
        else:
            _, k, n, target = saved
        if target <= n:
            runtime.note(f"{kind} k={k} N={n} target={target} attempt={tick} records={len(records)}")
            seeds = bank.bank(k, n, target, tick, [*records, *candidates])
            witness = run_search(runtime, directory, k, n, target, args.seconds, args.threads,
                                 (20261128 + tick * 104729) % 2**32, seeds)
            if witness is not None:
                if witness.size > public_bar:
                    destination, rows = record_path, records
                    label = "independent record"
                else:
                    destination, rows = candidate_path, candidates
                    label = "checked interior candidate"
                if all(w.signature() != witness.signature() for w in rows):
                    rows.append(witness)
                    atomic_text(destination, RECORD_HEADER + "".join(x.row() for x in rows))
                    runtime.note(f"{label} k={k} N={n} size={witness.size}")
        cursor[kind] += 1
        atomic_text(cursor_file, json.dumps(cursor) + "\n")
        completed += 1
        if (len(records) - certified >= 8 or time.monotonic() - last_flush >= 180
                or (args.jobs and completed == args.jobs)):
            flush()
            last_flush = time.monotonic()
        if args.jobs and completed == args.jobs:
            runtime.note(f"completed {completed} scheduled jobs")
            return


def run_smoke(runtime, root):
    bank = Baselines()
    witnesses = []
    for k, n, size in CONTROLS:
        directory = root / f"k{k}-N{n}"
        directory.mkdir()
        exact = bank.control_seed(k, n, size)
        witness = run_search(runtime, directory, k, n, size, 2, 1, n, [perturbed_control(exact)])
        if witness is None:
            raise ValueError(f"native search missed known jump k={k} N={n}")
        steps = sum(map(int, re.findall(r"swaps=(\d+)", (directory / "search.log").read_text())))
        if not steps:
            raise ValueError("known-jump control did not exercise weighted swaps")
        witnesses.append(witness)
        runtime.note(f"positive control k={k} N={n} size={size} APs=0 swaps={steps}")
    for k, _, _ in CONTROLS:
        try:
            Witness(k, k, tuple(range(1, k+1))).checked(k)
        except ValueError as error:
            if "-AP at" not in str(error):
                raise
        else:
            raise ValueError("independent checker accepted a progression")
    runtime.note("independent checker rejected all three AP controls")
    directory = root / "frontier-3-212"
    directory.mkdir()
    witness = run_search(runtime, directory, 3, 212, 44, 5, 2, 20261128,
                         bank.bank(3, 212, 44, 0, []))
    if witness:
        witnesses.append(witness)
    isolated = root / "wave4-records.tsv"
    atomic_text(isolated, RECORD_HEADER + "".join(x.row() for x in witnesses))
    if read_records(isolated) != witnesses:
        raise RuntimeError("record checkpoint round trip failed")
    certify(runtime, root, witnesses, 0)
    runtime.note("finite smoke passed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--smoke", action="store_true")
    parser.add_argument("--threads", type=int, choices=range(1, 7), default=6)
    parser.add_argument("--seconds", type=int, default=20, help="search time per scheduled job")
    parser.add_argument("--jobs", type=int, default=0, help="stop after this many jobs, or 0 to cycle")
    args = parser.parse_args()
    if args.seconds < 1 or args.jobs < 0:
        parser.error("expected positive seconds and nonnegative jobs")
    if args.smoke:
        root = Path(tempfile.mkdtemp(prefix="wave4-finite-smoke-", dir=HERE))
    else:
        root = HERE / "wave4-finite-work"
        root.mkdir(exist_ok=True)
    runtime = Runtime(HERE, HERE / "offline-wave4.log", HERE / "offline-status.txt")
    with runtime.lock(HERE / ".offline-wave4.lock"):
        try:
            runtime.guard()
            if not (HERE / "construct_wave4").is_file():
                raise RuntimeError("construct_wave4 is missing. Build with g++ -std=c++20 -O3 -march=native -fopenmp construct_wave4.cpp -o construct_wave4")
            runtime.note(f"starting {'smoke' if args.smoke else 'offline'} witness hunter in {root}")
            if args.smoke:
                run_smoke(runtime, root)
            else:
                run_hunt(runtime, root, args)
        except Stop as error:
            runtime.note(f"stopped cleanly: {error}")
        except (OSError, RuntimeError, ValueError) as error:
            runtime.note(f"stopped: {error}")
            return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
