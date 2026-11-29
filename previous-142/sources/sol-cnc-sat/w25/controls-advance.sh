#!/bin/bash
set -eu
bounds=()
while IFS=$'\t' read -r n cap rest; do
    [[ "$n" =~ ^[0-9]+$ ]] && bounds+=(--bound "$n:$cap")
done < w25/sweep.tsv
common=( --bound 102:64 --bound 103:64 --bound 104:64 --lex "${bounds[@]}" )
python3 -B encode.py 105 64 w25/proved105-pos "${common[@]}" --prefix-only \
    --witness w25/n100-64.witness
for n in 106 107 108; do
    python3 -B encode.py "$n" 64 "w25/next$n-pos" "${common[@]}" --bound 105:65 \
      --strides 2 3 5 --stride-windows --witness w25/n100-64.witness
done
python3 -B encode.py 117 68 w25/alt117-pos "${common[@]}" --bound 105:65 \
    --strides 2 3 --stride-windows --profile 16 16 16 16 4 --witness w25/control117.witness
bash w25/control-family.sh w25/{proved105,next106,next107,next108,alt117}-pos
