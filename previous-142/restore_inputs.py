from pathlib import Path
import argparse
import hashlib
import tarfile
import tempfile

parser = argparse.ArgumentParser(description='Restore archived SAT inputs and verification logs.')
parser.add_argument('directory', type=Path)
args = parser.parse_args()
base = Path(__file__).resolve().parent
dest = args.directory.resolve()
dest.mkdir(parents=True, exist_ok=True)
index = {}
for line in (base / 'inputs.tsv').read_text().splitlines():
    digest, name = line.split('  ', 1)
    target = (dest / name).resolve()
    if dest not in target.parents:
        raise ValueError(name)
    index.setdefault(digest, []).append(target)
with tempfile.TemporaryFile() as packed:
    for part in sorted(base.glob('sat-inputs.tar.gz.part*')):
        with part.open('rb') as source:
            import shutil
            shutil.copyfileobj(source, packed)
    packed.seek(0)
    with tarfile.open(fileobj=packed, mode='r|gz') as archive:
        for entry in archive:
            data = archive.extractfile(entry).read()
            if hashlib.sha256(data).hexdigest() != entry.name:
                raise ValueError(entry.name)
            for target in index.pop(entry.name):
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(data)
if index:
    raise ValueError('Missing archived inputs')
