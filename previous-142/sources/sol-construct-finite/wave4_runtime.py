"""Process supervision, checkpoint writes, and Lean axiom audits for Wave 4."""

from contextlib import contextmanager
from datetime import datetime
import fcntl
import os
from pathlib import Path
import re
import shutil
import signal
import subprocess
import tempfile
import time


MIN_FREE = 30 * 1024**3
LEAN_LOCK = "/tmp/erdos142-lean.lock"
LEAN_BIN = Path.home() / ".elan/toolchains/leanprover--lean4---v4.33.1/bin"
AXIOM_LINE = re.compile(r"^'([^']+)' depends on axioms:\s*\[([^]]*)\]", re.M)
AXIOM_SETS = {frozenset({"propext"}), frozenset({"propext", "Classical.choice", "Quot.sound"})}


class Stop(RuntimeError):
    pass


def stamp():
    return datetime.now().astimezone().isoformat(timespec="seconds")


def atomic_text(path, contents):
    with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent,
                                     prefix=f".{path.name}.", delete=False) as out:
        staged = Path(out.name)
        try:
            out.write(contents)
            out.flush()
            os.fsync(out.fileno())
            out.close()
            os.replace(staged, path)
            sync_directory(path.parent)
        finally:
            staged.unlink(missing_ok=True)


def sync_directory(path):
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def audit(logfile, declarations, *, full_only=False, subset_only=False):
    found = {}
    for name, line in AXIOM_LINE.findall(logfile.read_text()):
        if name in found:
            raise ValueError(f"duplicate axiom audit for {name} in {logfile}")
        found[name] = frozenset(x.strip() for x in line.split(",") if x.strip())
    wanted = (AXIOM_SETS - {frozenset({"propext"})}) if full_only else AXIOM_SETS
    allowed = wanted if not subset_only else {
        frozenset({"propext"}), frozenset({"propext", "Quot.sound"}),
        frozenset({"propext", "Classical.choice"}), *AXIOM_SETS
    }
    if found.keys() != set(declarations) or any(value not in allowed for value in found.values()):
        raise ValueError(f"unexpected axiom audit in {logfile}: {found}")
    return found


class Runtime:
    def __init__(self, here, log, state):
        self.here = here
        self.project = here.parents[1] / "formal-conjectures"
        self.log = log
        self.state = state
        self._signal = None
        self._lock_fd = None
        self.env = os.environ.copy()
        self.env["PATH"] = str(LEAN_BIN) + os.pathsep + self.env["PATH"]
        self.env["OMP_DYNAMIC"] = "FALSE"
        self.env["ELAN_NO_UPDATE_CHECK"] = "1"
        for signum in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP):
            signal.signal(signum, self._request_stop)

    def _request_stop(self, signum, _frame):
        self._signal = signal.Signals(signum).name

    def guard(self):
        if self._signal:
            raise Stop(f"received {self._signal}")
        home_free = shutil.disk_usage("/home").free
        if home_free < MIN_FREE:
            raise Stop(f"/home free space is {home_free / 1024**3:.2f} GiB (minimum 30 GiB)")
        if Path("/mnt/c").exists():
            c_free = shutil.disk_usage("/mnt/c").free
            if c_free < 2 * 1024**3:
                raise Stop(f"/mnt/c free space is {c_free / 1024**3:.2f} GiB (emergency floor 2 GiB)")
        else:
            c_free = 0
        d_mounted = os.path.ismount("/mnt/d")
        d_free = shutil.disk_usage("/mnt/d").free if d_mounted else 0
        if not ((d_mounted and d_free >= 50 * 1024**3) or c_free >= 30 * 1024**3):
            raise Stop(f"need /mnt/d >= 50 GiB ({d_free / 1024**3:.2f} GiB, mounted={d_mounted}) or /mnt/c >= 30 GiB ({c_free / 1024**3:.2f} GiB)")

    def note(self, message, *, status=True):
        line = f"{stamp()} {message}\n"
        print(line, end="", flush=True)
        with self.log.open("a", encoding="utf-8") as handle:
            handle.write(line)
        if status:
            atomic_text(self.state, line)

    @contextmanager
    def lock(self, path):
        with path.open("a") as handle:
            try:
                fcntl.flock(handle, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError as error:
                raise RuntimeError(f"another runner holds {path}") from error
            self._lock_fd = handle.fileno()
            try:
                yield
            finally:
                self._lock_fd = None

    @staticmethod
    def stop_children(children):
        for proc in children:
            if proc.poll() is None:
                try:
                    os.killpg(proc.pid, signal.SIGTERM)
                except ProcessLookupError:
                    pass
        deadline = time.monotonic() + 2
        for proc in children:
            try:
                proc.wait(timeout=max(0, deadline - time.monotonic()))
            except subprocess.TimeoutExpired:
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                proc.wait()
        # The group can contain Lean descendants even when flock itself has exited.
        for proc in children:
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass

    def launch(self, command, output, *, cwd=None, env=None):
        self.guard()
        # Keep the run lock while a child survives even an abrupt parent exit.
        inherited = (self._lock_fd,) if self._lock_fd is not None else ()
        with output.open("wb") as handle:
            return subprocess.Popen(command, cwd=cwd or self.here, env=env or self.env,
                                    stdout=handle, stderr=subprocess.STDOUT, pass_fds=inherited,
                                    stdin=subprocess.DEVNULL, start_new_session=True)

    def run(self, command, output, *, cwd=None, env=None, timeout=None):
        proc = self.launch(command, output, cwd=cwd, env=env)
        deadline = time.monotonic() + timeout if timeout is not None else None
        try:
            while (code := proc.poll()) is None:
                self.guard()
                if deadline is not None and time.monotonic() >= deadline:
                    raise RuntimeError(f"command timed out, see {output}")
                time.sleep(0.15)
            return code
        finally:
            if proc.poll() is None:
                self.stop_children([proc])

    def lean(self, source, logfile, *, search_paths=(), write_olean=True):
        if not (LEAN_BIN / "lake").is_file():
            raise RuntimeError(f"offline Lean 4.33.1 is missing from {LEAN_BIN}")
        env = self.env.copy()
        env["LEAN_PATH"] = os.pathsep.join(map(str, (*search_paths, self.here)))
        args = ["flock", LEAN_LOCK, "/usr/bin/time", "-f", "elapsed=%e s peak_rss=%M KiB exit=%x",
                str(LEAN_BIN / "lake"), "env", "lean", "-j1", "-DElab.async=false", "-M", "2300",
                "-DwarningAsError=true", f"--root={source.parent}"]
        if write_olean:
            args += ["-o", str(source.with_suffix(".olean"))]
        args.append(str(source))
        code = self.run(args, logfile, cwd=self.project, env=env)
        if code:
            raise RuntimeError(f"Lean exited {code}, see {logfile}")
