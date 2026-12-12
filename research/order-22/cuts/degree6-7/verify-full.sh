#!/bin/bash
set -euo pipefail
g++ -std=c++17 -O3 -march=native finish.cpp -o finish
python3 close.py
python3 crosscheck.py
python3 check_matrix.py
