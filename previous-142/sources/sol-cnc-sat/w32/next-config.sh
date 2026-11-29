# Sourced by prove-next.sh and replay-next.sh from the proof directory.
work="w32/n$n"
target=66
control_witness=w32/witness/105.witness
case "$n" in
    107)
        source=w25/next107
        bounds=(--bound 106 65)
        ;;
    108)
        source=w25/next108
        bounds=(--bound 106 65 --bound 107 65)
        ;;
    109)
        source=w25/next108
        bounds=(--bound 107 65 --bound 108 65)
        ;;
    110|111|112)
        source=w25/next108
        target=67
        control_witness="w32/witness/hunt/$n.witness"
        bounds=(--bound 108 65 --bound 109 66)
        if (( n > 110 )); then bounds+=(--bound "$((n-1))" 66); fi
        ;;
    *)
        printf 'Unsupported length %s\n' "$n" >&2
        exit 2
        ;;
esac
