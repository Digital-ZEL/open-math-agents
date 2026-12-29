"""Reconstruct the external depth-eleven comparison from sibling releases."""
import argparse
import hashlib
import json
from pathlib import Path

def require(test, reason):
    if not test:
        raise ValueError(reason)

def partition(census, groups):
    masks = set(census)
    require(len(masks) == len(census), "duplicate in census")
    require(masks and all(type(x) is int and 0 <= x < 2**55 for x in masks), "invalid census")
    seen = set()
    for name, items in groups.items():
        require(all(type(x) is int for x in items), "invalid mask in " + name)
        entries = set(items)
        require(len(entries) == len(items), "duplicate in " + name)
        require(entries <= masks, "unknown mask in " + name)
        require(seen.isdisjoint(entries), "overlap in " + name)
        seen.update(entries)
    keep = sorted(masks - seen)
    require(len(keep) + sum(map(len, groups.values())) == len(census), "incorrect partition")
    return keep

def numbers(path):
    return [int(s) for s in path.read_text().split()]

def compare(base, n):
    require(n in (13, 14), "unsupported order")
    census = numbers(base / "eleven" / f"kept11-{n}.txt")
    old = [int(m) for k,m,*_ in map(str.split, (base / "descent/dead.out").read_text().splitlines())
           if int(k) == n]
    added = ["more13"] if n == 13 else ["deeper14", "wide14", "horizon14"]
    groups = {"descent":old}
    for name in added:
        groups[name] = [m for m,_,_ in json.loads((base / name / "cases.json").read_text())]
    if n == 13:
        groups["roots64"] = numbers(base / "ancestors/roots.out")
        listed = []
        for name in ["fourlive","bandlive","twelvelive","sixteenlive","roots24",
                     "roots32","roots40","roots48","roots56","roots64"]:
            pairs = json.loads((base / name / "moves.json").read_text(), object_pairs_hook=list)
            listed.extend(int(k) for k,_ in pairs)
        require(sorted(listed) == sorted(groups["roots64"]), "inconsistent selected roots")
    keep = partition(census, groups)
    raw = "".join(str(x)+"\n" for x in keep).encode("ascii")
    report = {"order":n,"input":len(census),"removed":{k:len(v) for k,v in groups.items()},
              "remaining":len(keep),"sha256":hashlib.sha256(raw).hexdigest()}
    return report,raw

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base",type=Path,default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--write",type=Path,help="New directory for the two remaining lists")
    args = parser.parse_args()
    results = [compare(args.base,n) for n in (13,14)]
    if args.write:
        args.write.mkdir(exist_ok=False)
        for report,raw in results:
            (args.write / ("remaining-"+str(report["order"])+".txt")).write_bytes(raw)
    print(json.dumps([x for x,_ in results],indent=2))
