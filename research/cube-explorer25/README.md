# Signed cube explorer with 25 boundary starts

This edition adds [three boundary formulas](../cube-boundary25/README.md). The earlier explorer remains available for reproducing earlier counts.

Open Cube-explorer.html locally in a modern browser. Choose an even side from 10 to 210, then choose a start or a point on the green strip. The browser constructs the signed cube, checks every line sum and exports the nonzero cells as JSON. The research links require internet access.

The table in counts.csv lists distinct starts covered by the embedded formulas, including odd multipliers and reflections. These are lower bounds on the number of starts that work. Each listed start attains the lower bound of 3n²/2 nonzero entries. For example, side 52 has at least 922 such starts and side 210 has at least 5694. These finite counts go beyond the uniform guarantees in [the direct proof](../cube-affine/README.md) and [the divisor proof](../cube-divisors/README.md).

## Independent reproduction

Use Python 3.9+ and a C++17 compiler. From this directory run

```sh
python3 export.py > rows.txt
c++ -O3 -std=c++17 check.cpp -o check
./check < rows.txt
```

The Python program reads only the embedded table and compares the counts by side. The C++ program expects that export, with assertions enabled. It constructs the six nonzero cells in each selected block, accumulates all three directions and checks that every target value occurs exactly once. The expected output is `142494 8079296856`, counting arrays and line sums respectively. No external dependencies or network calls are needed.
