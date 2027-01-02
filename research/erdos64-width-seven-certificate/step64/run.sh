set -eu
cd "$(dirname "$0")"
echo '983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472  ../seven/wide.cpp'|sha256sum -c -
d=$(mktemp -d)
g++ -O2 -I../seven -fsanitize=undefined -fno-sanitize-recover -std=c++20 compare.cpp -o "$d/check"
"$d/check"
sed 's/for(Bits sub=possible;;/for(Bits sub=possible;sub;/' ../seven/wide.cpp > "$d/wide.cpp"
g++ -O2 -I"$d" -std=c++20 compare.cpp -o "$d/control"
rc=0
"$d/control" >"$d/log" 2>&1 || rc=$?
test "$rc" = 3
grep disagreement "$d/log"
echo PASS
