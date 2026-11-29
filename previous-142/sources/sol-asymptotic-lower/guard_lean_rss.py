"""Run one command and stop its Lean child if RSS approaches 2.5 GiB."""

import os
from pathlib import Path
import signal
import subprocess
import sys
from time import sleep

RSS_STOP_KIB = 2_590_000


def descendants(pid):
    path = Path(f"/proc/{pid}/task/{pid}/children")
    try:
        direct = [int(child) for child in path.read_text().split()]
    except FileNotFoundError:
        return
    for child in direct:
        yield child
        yield from descendants(child)


def lean_rss(pid):
    try:
        state = Path(f"/proc/{pid}/status").read_text().splitlines()
    except FileNotFoundError:
        return 0
    if state[0].split()[-1] != "lean":
        return 0
    return next((int(row.split()[1]) for row in state if row.startswith("VmRSS:")), 0)


with subprocess.Popen(sys.argv[1:], start_new_session=True) as child:
    while child.poll() is None:
        for pid in [child.pid, *descendants(child.pid)]:
            rss = lean_rss(pid)
            if rss >= RSS_STOP_KIB:
                print(f"Lean RSS guard stopped pid {pid} at {rss} KiB", file=sys.stderr)
                os.killpg(child.pid, signal.SIGKILL)
                break
        sleep(0.005)
    sys.exit(child.returncode if child.returncode >= 0 else 128-child.returncode)
