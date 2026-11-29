#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=10 OMP_THREAD_LIMIT=10
exec python3 w2_4_campaign.py run --solver residue_v3_campaign "$@" >> w2-4-campaign.log 2>&1
