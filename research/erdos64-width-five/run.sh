#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
for f in proof layers; do
    g++ -std=c++17 -O3 -Wall -Wextra "$f.cpp" -o "$d/$f"
    "$d/$f"
done
python3 checks.py
lean -o "$d/WidthFive.olean" WidthFive.lean
echo 'Searches and example checks passed.'
