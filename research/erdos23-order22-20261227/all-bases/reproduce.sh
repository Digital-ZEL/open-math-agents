#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
JOBS=${JOBS:-3}
src=$PWD
scratch=$(mktemp -d)
echo "Working in $scratch"
mkdir -p "$scratch"/{wide,higher/dense}
cp *.py *.cpp *.hpp "$scratch/"
cp higher/dense/*.{py,cpp,hpp} "$scratch/higher/dense/"
cp wide/*.{py,cpp,hpp} "$scratch/wide/"
cd "$scratch"
compile() { g++ -std=c++17 -O3 -march=native "$1.cpp" -o "$1"; }
compile run
compile full
python3 gen.py "$JOBS" > generation.log
python3 sweep.py "$JOBS" > sweep.log
cat parts/*.left | sort > pending.g6
cmp pending.g6 "$src/pending.g6"
(
 cd higher/dense
 compile run
 python3 extend.py "$JOBS" > sweep.log
 cat 13/*.left | sort > p13
 cat 14/*.left | sort > pending.g6
 cmp p13 "$src/higher/dense/p13"
 cmp pending.g6 "$src/higher/dense/pending.g6"
)
(
 cd wide
 compile wide
 python3 wide.py "$JOBS" > sweep.log
 cp ../full .
 python3 finalize.py
 cmp pending.g6 "$src/wide/pending.g6"
)
python3 summarize.py
cmp partitions.json "$src/partitions.json"
if [[ ${PROPOSE:-0} == 1 ]]; then
 python3 propose.py "$JOBS"
 (
  cd higher/dense
  cp ../../full .
  ./full < p13 > weights13
  python3 ../../propose.py "$JOBS"
 )
 python3 audit_weighted.py weights14 higher/dense/weights13 higher/dense/weights14 wide/weights14
fi
