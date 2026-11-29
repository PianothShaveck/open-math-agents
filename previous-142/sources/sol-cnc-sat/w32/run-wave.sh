#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
exec 9>w32/pipeline.lock
flock -n 9
bash w32/prove-next.sh 107 | tee -a w32/n107/pipeline.log
bash w32/prove-next.sh 108 3 | tee -a w32/n108/pipeline.log
bash w32/replay-109.sh
