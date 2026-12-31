# Order 28 with six units of deficit

All supplied graphs use labels starting at zero. The programs use only standard Python and a C++17 compiler with GCC-compatible bit operations. The proof file imports Std in Lean 4.33.1.

## Replay

The short replay reads every packed counter, verifies case and catalogue lengths, recomputes all sums and SHA-256 digests and requires zero survivors. This is an integrity check. Only full mode repeats the two searches.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B replay.py catalogue
python3 -B replay.py sample
JOBS=4 python3 -B replay.py full
lean Six.lean
```

The catalogue checker extends triangle-free graphs by every independent neighborhood and only merges isomorphic records after constructing an explicit bijection. The ten-vertex list, checker and expected counts are from the [previous search](https://github.com/Digital-ZEL/open-math-agents/pull/134). Sample mode also recompiles both traversals and checks two shards per case, including the final short shard. Set JOBS to a positive worker count. The default is two. Full mode can take several CPU hours.

## Individual intervals

The first two arguments specify a half-open interval of catalogue entries. The third is 10r+k for the oriented marked edge from the proof. Each program reads the catalogue from its beginning, including when the requested interval starts later.

```bash
g++ -O3 -std=c++17 rectangles.cpp -o rectangles
g++ -O3 -std=c++17 supports.cpp -o supports
./rectangles 12170 12172 40 < core10.txt
./supports 12170 12172 40 < core10.txt
```

For each core a C line contains its index, paired load profile count, number of recursive visits and survivor count. A survivor would first emit an R line containing the same index and 28 adjacency masks, ordered as the ten reordered core vertices, the eight vertices of A, the eight of B, x and y. Bit j denotes adjacency to j. A survivor, disagreement in profile counts, missing row, extra row or invalid counter stops the replay. Investigate such a result before using the theorem.

## Saved counts

In records.txt each line consists of a case number, a space and a Python Base85 string. Decode and decompress with zlib. Each core occupies four big-endian unsigned 64-bit words in catalogue order. They are the number of paired load profiles, rectangle visits, support visits and survivor count. A case contains 12,172 such records. The counters are labeled search counts including symmetries left in the traversal.

The digest in counts.json hashes one ASCII line per catalogue entry. Write the graph6 string followed by the four decimal counts, separated by single spaces with a trailing LF. Full mode compares all four fields at every core with the saved stream. The two searches may differ in visit counts. They must agree on profile counts by core and both report zero survivors.

## Testing both halves

From the extracted directory run the following command to optimize both sides of a partition at a specified edge.

```bash
python3 -B -c 'import json, dual_half as d; print(d.dual_half(**json.load(open("dual.json"))))'
```

In Math Harness use `python3 -B scripts/harness.py workflow dual-half --input examples/erdos128-dual.json` from the skill directory. Supply an even number of vertices through 512, a simple triangle-free edge list, the two adjacent labels in anchors and an optional nonnegative max_subsets. The default is 100,000. The eight-vertex example needs six choices. With max_subsets set to two it returns inconclusive. The best result before a cutoff may still certify a witness. A completed search only minimizes over partitions in which an endpoint is isolated on its own side. No negative result excludes an arbitrary sparse half.

## Three-edge verification

In three.txt each row gives the type index (star, path, two-edge path plus disjoint edge, or matching), the orbit size, the number of internal edges, their two-bit masks, the number of exceptional supports and their masks. The full supports beyond the exceptions are pairs. An exceptional support of size zero is encoded by zero. Two singletons can repeat. The Python checker verifies all three-edge graph types under permutations, then covers all exceptional multisets under each stabilizer.

The C++ counts in three_counts.txt give type index, orbit size, pair fillings, degree-compatible fillings, roots surviving initial propagation, recursive calls and completions. Catalogue mode regenerates the C++ counts. Run `python3 -B three_edges.py` for the separate Python completion search. Full mode includes both. The Python search checks the first four fields for every record and aborts on a completion or a node limit.
