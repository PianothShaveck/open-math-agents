"""Stop a build before its resident memory approaches the requested 2300 MiB."""
import os, signal, subprocess, sys, time
p=subprocess.Popen(sys.argv[1:], start_new_session=True)
while p.poll() is None:
    for path in (f'/proc/{p.pid}/task/{p.pid}/children',):
        try:
            roots=[p.pid]
            while roots:
                pid=roots.pop()
                try:
                    with open(f'/proc/{pid}/statm') as f: rss=int(f.read().split()[1])*os.sysconf('SC_PAGE_SIZE')
                    if rss >= 2250*1024**2:
                        print('RSS guard stopped the build',file=sys.stderr,flush=True)
                        os.killpg(p.pid,signal.SIGKILL)
                        break
                    with open(f'/proc/{pid}/task/{pid}/children') as f: roots.extend(map(int,f.read().split()))
                except (FileNotFoundError,ProcessLookupError):pass
        except (FileNotFoundError,ProcessLookupError):pass
    time.sleep(.01)
sys.exit(p.returncode)
