# Dense order-14 certificate pilot for Erdős 23

## What Lean proves

DensePool.verified gives a list of 81 representatives with packed certificates and a list of 225 target entries. It proves PoolLeaves.Represents between the two finite sets and PoolTable.Local14 for both sets. This is a bounded instance of the order-14 certificate requirement. It uses explicit groups with a checked permutation per additional graph. The theorem does not claim the full frontier is covered.

The external audit connects those lists to the prior inventory. Among 92,760 supplied order-14 masks, six have 27 edges and three have 28. There are 36 more edge positions after the first 11 vertices. At a ceiling of 28 edges each 27-edge prefix has 37 completions, including the empty extension. The three 28-edge prefixes allow only the empty extension. We include every such completion even if it fails a later order or degree screen. The audit independently checks distinctness, every permutation, the adjacency bit matrices, maximal independent sets and the strict cost inequality across 56,720 independent sets of the representatives.

## General bound

PrefixCutBudget.sufficient is a separate theorem. Store each undirected edge once. Let P be a fixed subset of E, which has at most b edges. Pick cuts S and T and a set X of edges in P crossing both cuts. Each cut loses at most b minus the size of X. An independent set J has an independent restriction K to the union of S and T. If at most k vertices of J lie outside that union, its price on S is at most the smaller of the number in S and one plus the number in T plus k. Interchange the cuts for the second price. If the sum of those bounds never exceeds v, it suffices to check

    2 * (b - |X|) + a * v < 36.

The file sufficient.json stores rows [order, decimal prefix mask, S, T, crossing edge count, v, slack]. For order 13 the parameters (a,b,k) are (8,27,2). For order 14 they are (7,28,3). S and T partition the first 11 vertices. The search kept cuts with at least 22 crossing edges at order 13 and 25 at order 14. The independent Python checker evaluates all 2,048 subsets for each reported prefix and verifies the hypotheses numerically for 133 order-13 and 52 order-14 rows. These are computational witnesses. Linking them to Lean graph enumeration and the original certificate API remains open. The nine pilot prefixes are already included in the order-14 data. Do not add these counts to the earlier exclusions.

## Reproduction

Use Lean 4.33.1 with the earlier [SafePoolTransfer](../safe-pool/) and Relay dependencies on LEAN_PATH, including the pinned Mathlib. In the release archive the inventory directory is alongside dense-pilot. From dense-pilot run

```sh
sha256sum --quiet -c sources.sha256
python3 audit.py ../inventory/remaining14.txt
python3 benchmark_audit.py ../inventory/remaining14.txt
python3 negative.py ../inventory/remaining14.txt
python3 check_bounds.py ../inventory
export LEAN_PATH=".:$LEAN_PATH"
for name in PrefixCutBudget DensePoolPilot; do
  lean -DautoImplicit=false -o "$name.olean" "$name.lean" && leanchecker -v "$name" || exit 1
done
```

The two Math Harness manifests pin the source and displayed statement of each module. Replay is relative to the supplied imports. The archive includes receipts.

## Measurement

The direct benchmark verifies 225 rows. The grouped benchmark verifies 81 rows and 144 links. Both use the same acceptance function on explicit lists. They do not time frontier generation, the prior streaming implementation or a complete proof. Measured once on Linux with one Lean thread, grouped first, with other jobs active. Elapsed time and peak resident memory include imports, elaboration and kernel decisions. Both benchmarks compiled. Direct took 107.07 seconds and 25,986,508 KiB. Grouped took 190.83 seconds and 41,962,288 KiB. Use direct evaluation as the baseline on this family. A general performance comparison would require repeated isolated trials.

```sh
export LEAN_NUM_THREADS=1
/usr/bin/time -f '%e %M' lean -DautoImplicit=false BenchGrouped.lean
/usr/bin/time -f '%e %M' lean -DautoImplicit=false BenchFull.lean
```
