# Replaying the four searches

**Terminal records.** All labels start at zero. The outside rows come first, followed by A and B in order, then x and y at 26 and 27. Side sizes are seven at degree eight and eight at degree nine.

Each record in terminal.txt or terminal9.txt has four space-separated fields.

1. The sum D of deficits on A.
2. A graph6 record on twelve vertices for degree eight, or the zero-based index into core10.txt for degree nine.
3. One four-digit hexadecimal block per row, in search order. Each block is two digits for the mask on A followed by two for B. Bit zero denotes the first vertex on a side.
4. A hexadecimal half mask with bit zero for vertex zero.

The Python readers repeat the row ordering and use edge_anchors.py to reconstruct the full graph. A row order is fixed by taking the vertex with most neighbors already ordered, then largest degree and smallest original label. They check maximality, degrees, edge counts, the two residual counts and every supplied half. Multiple records may describe isomorphic graphs. A terminal is an assignment reaching the graph check and passing the degree and total tests. It need not pass all half tests.

**Degree eight.** The raw nauty stream is fixed by the digest in replay.py. The two filtered streams use its original order. The count digest for each stream hashes one ASCII line per input. It contains the graph6 string, one space and the five decimal counters separated by single spaces, followed by LF. A rejection during initial screening has empty counters, retaining the space. The counters give load profiles, profiles passing support projection, completions, attachment visits and survivors of the final full-edge test. A positive survivor count fails the replay.

**Degree nine.** The digest uses one ASCII line per input in core10.txt order, including those discarded before profile generation. Each line gives the graph6 string and four decimal integers separated by single spaces and terminated by LF. These integers count load profiles, rectangle visits, support visits and completions. Both programs receive the full catalogue on standard input, a half-open range of indices and D. Full replay compares profile and terminal counts at every index, then every labeled graph including multiplicity.

**Packed checks.** At degree eight put edge ij for i < j at bit 28i+j and retain the separate mask of chosen labels. At degree nine move the chosen fourteen labels first, preserving order within the two groups, then put edge ij at bit j(j−1)/2+i. The first 91 bits are precisely the edges on the first fourteen vertices. Both encoders decode every edge again and compare all adjacency rows. Lean checks the edge count in each packed witness. The correspondence to the original records is external.

To run the degree-nine kernel checks in smaller independent batches, use this loop from the packet directory with Lean 4.33.1 on PATH.

```bash
set -euo pipefail
total=$(wc -l < terminal9.txt)
for ((i=0; i<total; i+=1536)); do
  stop=$((i+1536))
  if ((stop>total)); then stop=$total; fi
  python3 -B certify9.py "$i" "$stop" | lean --stdin
done
```

The catalogue checks use only isomorphism tests against explicit representatives. The degree-nine stream and its coverage checker are also supplied with the [regular result](https://github.com/Digital-ZEL/open-math-agents/pull/113). The twelve-vertex coverage checker comes from the [four-cycle search](https://github.com/Digital-ZEL/open-math-agents/pull/117). The search programs extend those sources to track a separate deficit budget on each side.
