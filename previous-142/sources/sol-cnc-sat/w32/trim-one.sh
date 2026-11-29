#!/bin/bash
set -eu
cd -- "$(dirname -- "$0")/.."
exec python3 -B w32/check-cube-batch.py --seal "$1"
