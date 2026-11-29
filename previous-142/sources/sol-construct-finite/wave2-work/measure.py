from pathlib import Path
from subprocess import Popen
import sys
import time

def rss_tree(pid):
    root = Path(f"/proc/{pid}")
    try:
        stat = (root / "status").read_text().splitlines()
    except (FileNotFoundError, ProcessLookupError):
        return 0
    children = set()
    for task in (root / "task").glob("*/children"):
        try:
            children.update(task.read_text().split())
        except (FileNotFoundError, ProcessLookupError):
            continue
    own = next((int(row.split()[1]) for row in stat if row.startswith("VmRSS:")), 0)
    return own + sum(rss_tree(p) for p in children)

t0 = time.monotonic()
with Popen(sys.argv[2:]) as command:
    peak = 0
    while command.poll() is None:
        peak = max(peak, rss_tree(command.pid))
        time.sleep(0.02)
Path(sys.argv[1]).write_text(
    f"Elapsed {time.monotonic() - t0:.2f} seconds\nPeak combined Lake and Lean RSS {peak} KiB\n"
    f"Exit status {command.returncode}\n"
)
sys.exit(command.returncode)
