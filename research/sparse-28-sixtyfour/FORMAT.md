# Replaying the incidence and support bounds

Use Python 3.10 or later and a C++17 compiler with GCC-compatible bit operations. Use Lean 4.33.1 for the separate proof file. All checks here run offline. Point TMPDIR at an executable temporary filesystem. Set CXX to the compiler path and JOBS to the desired positive worker count. The default is two.

## Rebuild from this directory

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover -v
python3 -B deficits.py
python3 -B star.py
JOBS=2 python3 -B replay.py
python3 -B marked.py
python3 -B marked.py sample
JOBS=4 python3 -B marked.py orbits
JOBS=4 python3 -B marked.py full
lean Incidences.lean
```

On macOS use `shasum -a 256 -c SHA256SUMS`. Do not substitute the short checks for a full search. A missing index, failed comparison, unexpected survivor or nonzero exit requires investigation. Do not claim an exclusion from an unfinished traversal.

## Checking the incidence theorem

The default `replay.py` run is a full recomputation of the incidence bound. It compiles the seven incidence programs and the catalogue checker, validates the complete order-ten list, checks the deficit extension trace against deficits.json and regenerates counts.json in memory. It compares the lists of weights and types directly and requires the complete output to match. No nauty installation is needed.

The keys 60 through 63 are W. A list name gives the weights below four in order and optionally the weights above four after a plus. Fill all remaining places with fours to obtain eighteen entries. For example 122333+5 has six light rows, eleven fours and one five. For each W the fields weights, admitted and passing count lists before tests, after type feasibility and after the light test.

In each record, labeled and passing count graphs reaching and passing the light extension tests. The labeled construction can already prune on the cost of smaller subsets. In the independent construction padded counts candidate catalogue representatives and weighted counts accepted permutations of weights on them. Compare existence and least_edges across these different counting conventions.

For surviving lists, required is the floor on edges among the rows of weight at least four. The fields types, words, local and retained count distinct column types, type multisets, locally feasible multisets and those passing the subfamily tests. A column is encoded by ten digits giving the cap followed by counts at weights one through nine. To check the SHA-256, sort the nine tokens in each word, join by single spaces, sort the lines in byte order and join by LF with no final LF. The empty list hashes the empty string.

The field signatures counts distinct descriptions of the columns restricted to weights at least four, with clipped caps. The ten entries of prefixes count paths from zero through nine placed columns, including multiplicity of the original words. The final complete field counts extensions through all light rows. Expect 179 lists, 121 initially feasible, 24 passing the light test, 70,819 retained words, 111,858 paths reaching depth nine and zero completions. The additional diagnostics after the vertical bar in prefix.cpp only run at a completion. No such diagnostic is used to prune the search.

## Replaying the six marked cases

`marked.py` with no arguments checks stored records, digests, sums and symmetry arithmetic. This is an integrity check. The catalogue mode adds an independent reconstruction of all cores. Sample mode checks selected intervals including nonempty counts and the final two cores. Orbits mode regenerates all profile counts. Full mode reruns all three traversals on every core. Allow several CPU hours for the latter.

The 122-edge keys are 53, 44 and 52. The 121-edge keys are 82, 81 and 80. For a single interval use a key from the corresponding list and compile the latter group with `-DTEN_DEFICITS`. The program reads from the start of core10.txt even for later intervals. Indices are zero-based with an exclusive upper endpoint.

```bash
for name in orbits rectangles supports
do
  g++ -O3 -std=c++17 -DTEN_DEFICITS "$name.cpp" -o "$name"
  "./$name" 12160 12172 82 < core10.txt
done
```

An O record gives index, oriented count N, exchange-fixed count F, and the quotient. Use (N+F)/2 for 44 and N otherwise. A C record gives index, quotient, visits and terminal count. An R line would report a survivor as 28 adjacency masks in core, A, B, x, y order. The replay rejects such a line. The only supported claims concern the six keys above.

Each records.txt line gives the key and Python base85 of a zlib stream containing one record per core. Its four unsigned big-endian 64-bit fields are N, F, visits and terminals. The digest in marks.json covers one ASCII line per core giving graph6 and those four decimal fields, single spaces between fields and a final LF per line. Expect 17,895,839 profiles at 122 edges and 372,359 at 121 edges. Both searches must agree on every profile count and visit count, with zero terminals.

## Star and workflow controls

The star check constructs columns of the eight-set. Its independent unit test builds rows in a fixed order, breaking ties in identical column histories. Both give 7,329 and 4,844 multisets. Only eight of the former have enough disjoint rows, and they force a triangle. The other tests include negative controls for missing indices, an unpaired orientation, an unexpected terminal and duplicate or malformed columns.

```bash
python3 -B -c 'import json, column_overlap as c; print(c.column_overlap(**json.load(open("overlap.json"))))'
```

With two disjoint independent sets and a common owner counted in every row weight, the example caps the largest intersection at three. Requiring four is excluded. Requiring three is inconclusive about the ambient graph. Stop on a weight outside the owner range or if either part can contain edges. The tests exhaust all incidence systems on three small pairs of parts and check a sharp example on nine owners.

In the installed Math Harness use `python3 -B scripts/harness.py workflow column-overlap --input examples/erdos128-column-overlap.json`.

## Scope of the Lean check

The Lean file imports Std and prints the axioms of 26 supporting results. These include the cost inequalities, balancing, numerical endpoint implications, existence of a column of size at least eight, and constraints on the star. To try a false control in a copy, change the conclusion of finalCeiling to m ≤ 46. The hypotheses permit m = 47. Lean does not certify the C++ or Python searches, their coverage or the final graph theorem.

## Forced edges from known supports

```bash
python3 -B -c 'import json, disjoint_degrees as d; print(d.disjoint_degrees(**json.load(open("degrees.json"))))'
```

Use `python3 -B scripts/harness.py workflow disjoint-degrees --input examples/erdos128-disjoint-degrees.json` in the installed skill. Each integer mask encodes a row's contacts with vertices outside the row set. Degrees are exact targets within the row set. A common contact forbids an edge. If every remaining choice is needed, force all of them. When the forced degree is met, remove the other choices. Delete edges that would close a forced triangle. Repeat until stable or contradictory.

The example is one of the eight surviving star incidence patterns before the last test. The forced triangle has zero-based vertices 12, 13 and 14. The input with supports [1,2,4] and degrees [2,1,1] is inconclusive. A fixed point is a necessary restriction only. Stop if the degree targets include external edges or if triangles are allowed.
