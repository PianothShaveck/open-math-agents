#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
W32_FRESH_REPLAY=1 bash w32/replay-next.sh 108
