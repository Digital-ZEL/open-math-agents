# All 328 ranked cases at depth 11

RankedCases.verified checks distinctness, lengths and exclusions for 199 order-13 and 129 order-14 decimal masks. The lists are explicit. Each is definitionally equal to the concatenation of the corresponding lists in the 129 proof blocks from [Relay](../relay/). This theorem concerns just the ranked cases. It does not assert that those cases exhaust the graph search or discharge the remaining assumptions of Relay14Check.checked.

Use Lean 4.33.1 with the compiled Relay blocks and their dependencies on LEAN_PATH. Run these commands in this directory.

```sh
sha256sum --quiet -c sources.sha256
lean -DautoImplicit=false -o Ranked.olean Ranked.lean
LEAN_PATH=".:$LEAN_PATH" leanchecker -v Ranked
python3 compare.py ../prior/Erdos23-after-Laurel-queue.csv
```

The last step uses the inventory archive and checks exact integers, including multiplicities. The optional Math Harness manifest checks the module against its reviewed theorem statement relative to its imports.
