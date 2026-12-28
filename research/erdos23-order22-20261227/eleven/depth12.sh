#!/usr/bin/env bash
set -euo pipefail
sha256sum --quiet -c sources.sha256
mkdir -p chunks
pids=()
for n in 13 14; do
 split -n r/3 -d run$n.actual chunks/in$n-
 for i in chunks/in$n-??;do ./enumerate "$n" 11 "$i" > "$i.out" & pids+=($!); done
done
g++ -O3 -Wall -Wextra -std=c++17 Direct12.cpp -o direct12
./direct12
for p in "${pids[@]}";do wait "$p";done
python3 compare12.py |tee raw.actual
cmp raw.out raw.actual
for n in 13 14;do ./cap "$n" level12-$n.actual >kept12-$n.actual;done
python3 verify.py 12 |tee screened.actual
cmp screened.out screened.actual
