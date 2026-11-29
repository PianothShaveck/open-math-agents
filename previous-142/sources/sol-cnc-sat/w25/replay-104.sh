#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
bash w25/build-check.sh
bash w25/check-one.sh --cubes boot/strong104.cnf w25/refined/first104.units \
    w25/refined/first104-cover.lrat w25/refined/first104-{0,1,2,3}.trim.lrat \
    w25/first104-{1,2,3}.trim.lrat
