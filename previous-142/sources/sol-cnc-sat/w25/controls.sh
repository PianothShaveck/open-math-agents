#!/bin/bash
set -eu
bounds=()
while IFS=$'\t' read -r n cap rest; do
    [[ "$n" =~ ^[0-9]+$ ]] && bounds+=(--bound "$n:$cap")
done < w25/sweep.tsv
base_large=(--bound 102:64 --bound 103:64 --lex)
base_strong=(--bound 5:4 --bound 24:17 --bound 35:24 --bound 40:28 --bound 50:33 --bound 53:35)
python3 -B - <<'PY'
from pathlib import Path
for n in (104, 117):
    m = Path(f'controls/n{n}.model').read_text().split()[1:]
    w = [x for x in map(int, m) if 1 <= x <= n]
    Path(f'w25/control{n}.witness').write_text(" ".join(map(str, w)) + "\n")
PY
python3 -B encode.py 104 64 w25/first104-pos "${base_large[@]}" "${base_strong[@]}" \
    --strides 2 3 5 --witness w25/control104.witness
python3 -B encode.py 104 64 w25/band104-pos "${base_large[@]}" "${bounds[@]}" \
    --prefix-only --witness w25/control104.witness
python3 -B encode.py 105 64 w25/n105-pos "${base_large[@]}" "${bounds[@]}" \
    --strides 2 3 5 --witness w25/control104.witness
python3 -B encode.py 108 64 w25/n108-pos "${base_large[@]}" "${bounds[@]}" \
    --strides 2 3 5 --witness w25/control104.witness
python3 -B encode.py 117 68 w25/bal117-pos "${base_large[@]}" "${bounds[@]}" \
    --prefix-only --strides 2 3 --profile 16 16 16 16 4 --witness w25/control117.witness
bash w25/control-family.sh w25/{first104,band104,n105,n108,bal117}-pos
