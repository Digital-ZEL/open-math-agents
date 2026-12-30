set -eu
g++ -O3 -std=c++17 -fopenmp audit.cpp -o audit
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-14}
for n in 52 51 50 49 48; do
 ./audit "$n" > high$n.txt 2> freq$n.txt
 tail -1 freq$n.txt
done
