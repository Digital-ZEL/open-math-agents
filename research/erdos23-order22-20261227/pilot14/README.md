# Erdős 23 · One unscreened 14-vertex partition

This pilot covers only nauty class 0/500 for triangle-free 14-vertex bases of maximum degree six and 18 through 27 edges. There are 6,794,307 generated records in this class. Of these, nine required general cuts in this run. All nine exact keys belong to the earlier Lean-verified table in [universal-cuts](../universal-cuts/). The solver also produced fresh integer weights with positive margins for those nine. The general argument is in [base13](../base13/BaseCut.lean), with seven rows for this dimension. The large run is external and has not received the additional independent clique-recursion audit used on 13 vertices.

Run in this directory with nauty 2.8.8, Python 3.10+ and g++ supporting C++17.

    python3 check.py ../universal-cuts/all14
    g++ -O3 -march=native -std=c++17 maximal.cpp -o maximal
    nauty-geng -utD6 14 18:27 0/500
    nauty-geng -tD6 14 18:27 0/500 > shard.g6
    ./maximal < shard.g6 > actual.left 2> actual.log
    cmp actual.left t14.left
    tail -1 actual.log

The expected summary is 6794307 records, 9 exceptions, 66732017 terms in independent-cut certificates. Different floating-point trajectories may produce different certificates. The counts do not extend to the remaining classes.
