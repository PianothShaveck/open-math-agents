"""Measure one native Lean checker process and stop it before its RSS budget."""
from pathlib import Path
import resource
import subprocess
import sys
import time

limit_kib = 1750000
started = time.monotonic()
process = subprocess.Popen(sys.argv[1:])
status_path = Path(f"/proc/{process.pid}/status")

while process.poll() is None:
    try:
        fields = status_path.read_text().splitlines()
    except (FileNotFoundError, ProcessLookupError):
        break
    for field in fields:
        if field.startswith("VmHWM:") and int(field.split()[1]) >= limit_kib:
            print(f"Lean checker reached the {limit_kib} KiB RSS guard", file=sys.stderr)
            if process.poll() is None:
                process.kill()
            break
    time.sleep(0.025)

status = process.wait()
elapsed = time.monotonic() - started
peak = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
print(f"{elapsed:.2f} elapsed, {peak} KiB peak RSS", file=sys.stderr)
sys.exit(128 - status if status < 0 else status)
