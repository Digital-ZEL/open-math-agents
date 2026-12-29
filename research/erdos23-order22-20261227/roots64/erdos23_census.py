"""Audit order-13 batch membership and list remaining roots. No Lean verdicts."""
import argparse
import json
from collections import defaultdict
from pathlib import Path

def require(condition, message):
    if not condition:
        raise ValueError(message)

def unique_object(pairs):
    result = {}
    for k, v in pairs:
        require(k not in result, f"duplicate root {k}")
        result[k] = v
    return result

def mask(line):
    graph = line.split()[0] if line.strip() else ""
    require(len(graph) == 14 and graph.startswith("L") and
            all(63 <= ord(c) <= 126 for c in graph[1:]), "expected order-13 graph6")
    bits = "".join(f"{ord(c)-63:06b}" for c in graph[1:])
    return int(bits[::-1], 2)

def read_keys(paths):
    result = set()
    for path in paths:
        for line in path.read_text().splitlines():
            key = mask(line)
            require(key not in result, f"duplicate terminal {key}")
            result.add(key)
    return result

def check(inventory, batches):
    require(bool(inventory), "empty inventory")
    parents = defaultdict(set)
    leaves = defaultdict(set)
    for m in inventory:
        require(type(m) is int and 0 <= m < 2**78, "invalid terminal")
        root = m % 2**55
        parents[root].add(m % 2**66)
        leaves[root].add(m)
    seen = set()
    for data, supplied in batches:
        require(isinstance(data, dict) and data, "expected nonempty moves object")
        expected = set()
        for s, value in data.items():
            root = int(s)
            require(str(root) == s and root in leaves, f"unknown root {s}")
            require(root not in seen, f"overlapping root {s}")
            require(isinstance(value, list) and len(value) == 3, "bad moves entry")
            ps = value[0]
            require(isinstance(ps, list) and all(type(p) is int for p in ps), "invalid parents")
            require(len(ps) == len(set(ps)) and set(ps) == parents[root],
                    f"parent mismatch for {s}")
            expected.update(leaves[root])
            seen.add(root)
        require(supplied == expected, "missing or extra terminal")
    def counts(r):
        return {"root": str(r), "parents": len(parents[r]), "terminals": len(leaves[r])}
    remaining = sorted(leaves.keys()-seen, key=lambda r: (len(leaves[r]), r))
    return {"scope": "external masks only, no proof or publication status",
            "included_roots": len(seen), "included_parents": sum(len(parents[r]) for r in seen),
            "included_terminals": sum(len(leaves[r]) for r in seen),
            "remaining_roots": len(remaining), "remaining": [counts(r) for r in remaining]}

def audit(ancestors, prior, dirs):
    inv = read_keys([ancestors/"extra.out", prior/"proposals.out"])
    def batch(d):
        return (json.loads((d/"moves.json").read_text(), object_pairs_hook=unique_object),
                read_keys([d/"selected.out"]))
    report = check(inv, map(batch, dirs))
    require(set(map(int, (ancestors/"parents.out").read_text().split())) ==
            {m % 2**66 for m in inv}, "parent inventory differs from projection")
    require(set(map(int, (ancestors/"roots.out").read_text().split())) ==
            {m % 2**55 for m in inv}, "root inventory differs from projection")
    return report

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ancestors", type=Path)
    parser.add_argument("prior", type=Path)
    parser.add_argument("batches", type=Path, nargs="+")
    args = parser.parse_args()
    print(json.dumps(audit(args.ancestors, args.prior, args.batches), indent=2))
