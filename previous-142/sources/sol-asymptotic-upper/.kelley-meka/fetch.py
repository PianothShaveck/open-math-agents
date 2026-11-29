from pathlib import Path
from urllib.request import urlopen
from urllib.error import URLError
import re
import time

root = Path(__file__).resolve().parent / "src"
sources = {
    "ErdosProblems": ("plby/lean-proofs", "8822f7ddef30fadbd92e1c6ab4ed897af356af5e", "src/latest/"),
    "APAP": ("YaelDillies/apap", "40a6a348fa3629d2faa0be428b1876e5c05fb6da", ""),
    "AddCombi": ("leanprover-community/add-combi", "a78c4546df6d6af94776aaa821e565bdb65d5c05", ""),
}
imports = re.compile(r"^\s*(?:(?:public|meta|private)\s+)*import\s+([\w.]+)", re.M)
done = set()
external = set()
order = []

def fetch(url):
    for attempt in range(4):
        try:
            with urlopen(url, timeout=15) as response:
                return response.read()
        except URLError:
            if attempt == 3:
                raise
            time.sleep(attempt + 1)

def visit(module):
    if module in done:
        return
    done.add(module)
    prefix = module.split(".", 1)[0]
    if prefix not in sources:
        external.add(module)
        return
    repo, revision, subdir = sources[prefix]
    path = Path(*module.split(".")).with_suffix(".lean")
    local_file = root / path
    if not local_file.exists():
        content = fetch(f"https://raw.githubusercontent.com/{repo}/{revision}/{subdir}{path}")
        local_file.parent.mkdir(parents=True, exist_ok=True)
        local_file.write_bytes(content)
    for dependency in imports.findall(local_file.read_text()):
        visit(dependency)
    order.append(str(path))

visit("ErdosProblems.Erdos140")
(root.parent / "modules.txt").write_text("\n".join(order) + "\n")
print(f"{len(order)} modules")
print("\n".join(sorted(external)))
