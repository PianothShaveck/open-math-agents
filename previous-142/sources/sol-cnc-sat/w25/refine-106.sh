#!/bin/bash
set -eu
work=w25/next106-refined
mkdir -p "$work"
: > "$work/cubes.units"
: > "$work/reuse.tsv"
jobs=()
index=0
original=0
while read -r original_cube; do
    target="$work/cube-$index"
    if [[ -s "w25/next106-$original.lrat" ]]; then
        printf '%s\n' "$original_cube" >> "$work/cubes.units"
        printf '%s\t%s\n' "$target" "w25/next106-$original" >> "$work/reuse.tsv"
        index=$((index+1))
    else
        before=${original_cube% 0}
        ./cube "w25/next106-$original.cnf" 106 1 > "$work/split-$original.units"
        while read -r suffix; do
            printf '%s %s\n' "$before" "$suffix" >> "$work/cubes.units"
            jobs+=("$work/cube-$index")
            index=$((index+1))
        done < "$work/split-$original.units"
    fi
    original=$((original+1))
done < w25/next106.units
python3 -B split.py w25/next106 "$work/cube" "$work/cubes.units"
while IFS=$'\t' read -r target source; do
    cmp "$target.cnf" "$source.cnf"
    ln -f "$source.lrat" "$target.lrat"
done < "$work/reuse.tsv"
python3 -B w25/cover.py w25/next106.cnf "$work/cubes.units" "$work/cover.cnf"
bash w25/solve.sh 10 "$work/cover"
bash w25/check-one.sh --cover w25/next106.cnf "$work/cubes.units" "$work/cover.lrat" > "$work/cover-check.log" 2>&1
head -n -1 "$work/cubes.units" > "$work/missing.units"
status=0
bash w25/check-one.sh --cover w25/next106.cnf "$work/missing.units" "$work/cover.lrat" \
    > "$work/cover-negative.log" 2>&1 || status=$?
test "$status" = 1
if ((${#jobs[@]})); then
    bash w25/solve.sh 120 "${jobs[@]}"
fi
proofs=()
for ((i=0; i<index; ++i)); do
    tag="$work/cube-$i"
    if [[ -s "$tag.lrat" ]]; then
        bash w25/trim-one.sh "$tag"
        bash w25/check-one.sh "$tag.cnf" "$tag.trim.lrat" > "$tag.check.log" 2>&1
        proofs+=("$tag.trim.lrat")
    fi
done
if ((${#proofs[@]} == index)); then
    bash w25/check-one.sh --cubes w25/next106.cnf "$work/cubes.units" "$work/cover.lrat" "${proofs[@]}" \
        > "$work/final-check.log" 2>&1
fi
