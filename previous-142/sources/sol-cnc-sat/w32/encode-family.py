"""Regenerate root and control CNFs with the checked-family encoding."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from encode import build


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def build_tag(source, dest, n, k, new_bounds, witness):
    spec = json.loads(Path(source).with_suffix(".json").read_text())
    spec.pop("used_bounds")
    assert spec["published"] is False and not spec.get("maximal_z1")
    spec.update(tag=str(dest), n=n, k=k, witness=witness)
    spec["bound"] = [[length, cap] for length, cap in spec["bound"] if length < n]
    spec["bound"].extend(new_bounds)
    build(argparse.Namespace(**spec))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("source")
    parser.add_argument("dest")
    parser.add_argument("n", type=int)
    parser.add_argument("k", type=int)
    parser.add_argument("--bound", action="append", nargs=2, type=int, default=[])
    parser.add_argument("--witness")
    args = parser.parse_args()
    dest = Path(args.dest)
    path = dest.with_suffix(".cnf")
    metadata = dest.with_suffix(".json")
    suffixes = (".cnf", ".model") if args.witness else (".cnf",)
    with tempfile.TemporaryDirectory(dir=path.parent) as directory:
        tag = Path(directory) / "regenerated"
        build_tag(args.source, tag, args.n, args.k, args.bound, args.witness)
        if not metadata.is_file():
            staged_metadata = tag.with_suffix(".json")
            record = json.loads(staged_metadata.read_text())
            record["tag"] = str(dest)
            staged_metadata.write_text(json.dumps(record, indent=2) + "\n")
            for suffix in suffixes:
                tag.with_suffix(suffix).replace(dest.with_suffix(suffix))
            staged_metadata.replace(metadata)
            return
        for suffix in suffixes:
            rebuilt = tag.with_suffix(suffix)
            original = dest.with_suffix(suffix)
            assert rebuilt.read_bytes() == original.read_bytes(), f"Changed on regeneration: {original}"
    print(f"{path}: byte-identical regeneration; sha256={digest(path)}")


if __name__ == "__main__":
    main()
