#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -f "$build"/{cycles,audit,first.csv,second.csv}; rmdir "$build"' EXIT
g++ -O3 -Wall -Wextra -std=c++17 cycles.cpp -o "$build/cycles"
g++ -O3 -Wall -Wextra -std=c++17 independent.cpp -o "$build/audit"
"$build/cycles" > "$build/first.csv"
"$build/audit" > "$build/second.csv"
python3 verify.py "$build/first.csv" "$build/second.csv"
cmp first.csv "$build/first.csv"
cmp second.csv "$build/second.csv"
