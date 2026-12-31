# Replay records

All indices start at zero. The scripts resolve input files relative to their own directory.

## The 124-edge search

The two programs rectangles and supports read core10.txt on standard input. Arguments are a starting index, an exclusive stopping index and the decimal number 10r+k. The core catalogue and extension checker come from the degree-nine searches in [PR 113](https://github.com/Digital-ZEL/open-math-agents/pull/113) and [PR 131](https://github.com/Digital-ZEL/open-math-agents/pull/131).

The graph6 stream has ten vertices per line. Reorder rows as described in the proof. In each R output record the core index is followed by 28 integer adjacency masks. The rows occupy 0–9, A occupies 10–17, B occupies 18–25, and x,y are 26,27. Bit j indicates a neighbor at j. For every core the C line gives its index, the number of paired load profiles, the number of recursive mask visits and the number of R records. A survivor passes the degree and total checks and has no eight-plus-six witness at any full edge.

For each case, counts.json hashes one ASCII line per catalogue entry in the original order. Each line is the graph6 string followed by the profile count, rectangle visits, support visits and survivor count. Separate fields by single spaces and terminate each line with LF. The two traversals are required to agree on the profile and survivor counts and every labeled survivor, including multiplicities.

In terminal.json each row is a pair of eight-bit integers, first the neighbors on A and then those on B. The core and these masks determine all edges by maximality. The half field lists the chosen fourteen original labels. Entry i of to_example is the image of vertex i in four.json. The checker verifies every mapped edge and that both endpoints are fixed. The four records are sorted by core and then by the tuple of adjacency masks.

## The 123-edge search

Each record of six.txt gives the case number from 0 to 3 in the order of the proof table, the orbit size, the number of internal edges followed by those edges, and the number of larger supports followed by those supports. Internal edges and supports use six-bit masks. Each row of six-counts.txt gives case, orbit size, pair fillings, degree-compatible fillings, roots surviving initial propagation, recursive calls and completions. Counts are for the representative only.

The Python checker constructs the entire universe of larger-support multisets. It expands the orbits in six.txt under every permutation of the six preserving the fixed internal edges. It rejects overlap, missing records and wrong multiplicities. It compares the two filling counts row by row and requires zero completions. The C++ traversal reproduces all seven output fields. Its input is the checked six.txt stream.

## Independent checks

The Python checks use only the standard library. In catalogue mode the replay also builds and executes the C++ coverage checker and six-point search. In full mode both long searches run in shards of ten catalogue entries. The last shard has two entries. All 8,526 shards per traversal must agree with the recorded counts and witnesses. Lean checks the integer masks reconstructed by the Python reader. The proof source uses kernel reduction without native_decide or extra axioms.
