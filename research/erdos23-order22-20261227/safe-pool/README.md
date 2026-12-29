# Partial graph relabelings for Erdős 23 at order 22

SafePool.checked derives the same H1 target as Relay14Check.checked. It requires two Boolean certificate checks. Each check now ranges over a pool computed from the entire corresponding frontier. This statement is conditional. No certificate family is supplied here.

For each graph E a hint may suggest a graph F and a permutation. SafePool.pick checks the permuted adjacency function against the suggested graph. If the test fails or the hint is absent, E itself stays in the pool. The image operation removes duplicates. SafePool.covers proves that every input is represented, including those with bad hints. SafePool.size proves the pool cannot be larger than the original frontier. SafePool.reuse shows that a fully valid old map yields a subset of its declared representative set.

This approach trades the two separate coverage premises for an explicit computation over the frontier. The earlier streaming check may use less memory. No speedup or small pool size is guaranteed. Relay's skip lists are unchanged and use 326 of the 328 ranked cases.

Three kernel controls on three vertices test an invalid edge deletion, an incorrect identity map, and a successful merge by swapping two vertices.

## Replay

Use Lean 4.33.1 with the earlier [Relay](../relay/) module and its dependencies compiled on LEAN_PATH. From this directory run

```sh
sha256sum --quiet -c sources.sha256
lean -DautoImplicit=false -o SafePoolTransfer.olean SafePoolTransfer.lean
LEAN_PATH=".:$LEAN_PATH" leanchecker -v SafePoolTransfer
```

SafePoolTransferGate.json pins the reviewed module and displayed theorem for Math Harness replay relative to those imports.
