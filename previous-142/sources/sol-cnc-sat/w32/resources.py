"""Shared disk floors and local locks for the w32 proof pipeline."""
import argparse
from contextlib import contextmanager
import fcntl
import hashlib
import os
from pathlib import Path
import shutil
import stat
import time


INVALID_RAW_PROOF = 65
GIB = 1024**3
DISK_FLOORS = {Path("/mnt/d"): 50, Path("/home"): 30, Path("/mnt/c"): 30}
LOCK_DIR = Path(__file__).resolve().parent / ".locks"
TRACE_SUFFIXES = (
    ".pending.lrat", ".warm.prefix.lrat", ".next.pending.lrat",
    ".composed.pending.lrat", ".trim.pending.lrat",
)


def check_disk():
    for path, minimum in DISK_FLOORS.items():
        if path.parent == Path("/mnt") and not path.is_mount():
            raise OSError(f"w32 disk guard: {path} is not mounted")
        free = shutil.disk_usage(path).free
        if free < minimum * GIB:
            raise OSError(f"w32 disk guard: {path} has {free / GIB:.2f} GiB free, need {minimum} GiB")


def lock_directory():
    LOCK_DIR.mkdir(mode=0o700, exist_ok=True)
    info = LOCK_DIR.lstat()
    if not stat.S_ISDIR(info.st_mode) or info.st_uid != os.getuid() or info.st_mode & 0o077:
        raise OSError(f"w32 lock directory must be private to this user: {LOCK_DIR}")
    return LOCK_DIR


@contextmanager
def proof_slot(operation, limit):
    directory = lock_directory()
    while True:
        check_disk()
        for index in range(limit):
            with (directory / f"{operation}-{index}.lock").open("a") as lock:
                try:
                    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
                except BlockingIOError:
                    continue
                yield lock.fileno()
                return
        time.sleep(0.2)


def tag_lock(tag):
    key = hashlib.sha256(os.fsencode(tag.resolve())).hexdigest()
    return lock_directory() / f"leaf-{key}.lock"


def discard_pending(tag):
    for suffix in TRACE_SUFFIXES:
        tag.with_suffix(suffix).unlink(missing_ok=True)


def sync_directory(path):
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--check-disk", action="store_true")
    mode.add_argument("--tag-lock", type=Path)
    args = parser.parse_args()
    try:
        if args.check_disk:
            check_disk()
        else:
            print(tag_lock(args.tag_lock))
    except OSError as error:
        parser.exit(75, f"{error}\n")
