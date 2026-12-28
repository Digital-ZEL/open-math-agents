#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
g++ -O3 -Wall -Wextra -std=c++17 ../eleven/Terminal.cpp -o terminal
python3 children.py ../eleven/locations.out > children.actual
cmp children.out children.actual
