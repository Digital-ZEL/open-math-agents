#!/bin/bash
# Build into a new directory. The optional quick mode only replays the spill rows.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dest="$(mktemp -d "${TMPDIR:-/tmp}/cut22.XXXXXXXX")"
echo "Scratch and results under $dest"
cp "$src"/*.{cpp,inc,py,g6,sh,json} "$dest"/
cd "$dest"
export geng="${GENG:-nauty-geng}"
case "${1:-full}" in
  full) bash run.sh ;;
  quick) cp -r "$src/main" .; g++ -std=c++17 -O3 -march=native pass.cpp -o fast ;;
  *) echo 'Expected quick or full' >&2; exit 2 ;;
esac
bash verify-full.sh
cmp verified.json "$src/../checks/verified.json"
if [[ "${RECOUNT:-0}" == 1 ]]; then bash census.sh; fi
