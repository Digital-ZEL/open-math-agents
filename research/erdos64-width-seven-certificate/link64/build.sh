set -eu
cd "$(dirname "$0")"
echo '983f695ac6b7f65260e42f1a4d820728623162ef345102daf34c1cec6b605472  ../seven/wide.cpp
84647475598d1646805dd2a5548327d44042268054f0360c550e73eeabee775a  ../seven/moves.cpp' |sha256sum -c -
d=$(mktemp -d)
sed 's/std::string pack() const/std::string pack(std::string* labels) const/; /int u=id\[i\];/a\            labels->push_back(char(u));' ../seven/wide.cpp >"$d/producer.cpp"
g++ -I"$d" -O3 -march=native -std=c++20 -fopenmp -DWRITE_LINKS links.cpp -o "$d/write"
g++ -O3 -march=native -std=c++20 -fopenmp links.cpp -o "$d/read"
echo "$d" >toolsdir
(cd certificate; "$d/write" > ../write.log)
(cd certificate; "$d/read" > ../read.log)
cmp write.log read.log
tail -1 read.log
