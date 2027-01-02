set -eu
cd "$(dirname "$0")"
ulimit -c 0
d=$(mktemp -d)
echo '983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472  ../seven/wide.cpp' | sha256sum -c -
sed '/int u=id\[i\];/a\            saved[i]=u;' ../seven/wide.cpp > "$d/instrumented.cpp"
for sign in signed unsigned; do
 g++ -I"$d" -f"$sign"-char -O2 -fsanitize=undefined -fno-sanitize-recover -std=c++20 probe.cpp -o "$d/check"
 "$d/check"
done
sed -i 's/code.push_back(130+first(prev))/code.push_back(4+first(prev))/' "$d/instrumented.cpp"
g++ -I"$d" -O2 -std=c++20 probe.cpp -o "$d/bad"
rc=0
"$d/bad" >"$d/fail" 2>&1 || rc=$?
test "$rc" = 134
grep 'h.edge' "$d/fail"
echo 'mutation detected'
