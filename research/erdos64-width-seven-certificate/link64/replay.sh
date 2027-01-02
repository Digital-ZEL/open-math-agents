set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
echo '84647475598d1646805dd2a5548327d44042268054f0360c550e73eeabee775a  ../seven/moves.cpp' |sha256sum -c -
sha256sum -c certificate.sha256 > /dev/null
g++ -O3 -march=native -fopenmp -std=c++20 links.cpp -o "$d/read"
python3 controls.py "$d/read"
(cd certificate; "$d/read" > "$d/replay.log")
cmp "$d/replay.log" read.log
tail -1 "$d/replay.log"
