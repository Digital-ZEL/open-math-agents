"""Check sparse order-five cubes and their reflected copies with Python 3.10+."""
from itertools import product
from pathlib import Path
import argparse
import json

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "five.json"

def unique(items):
    data = dict(items)
    if len(data) != len(items):
        raise ValueError("Repeated start")
    return data

def check(a, entries):
    count = 37 if -74 <= a <= 0 else 38
    if not isinstance(entries, list) or len(entries) != count:
        raise ValueError(f"Wrong support at {a}")
    cube = [0]*125
    for xyz, value in entries:
        if not isinstance(xyz, list) or len(xyz) != 3 or any(type(i) is not int or i not in range(5) for i in xyz):
            raise ValueError(f"Invalid coordinates at {a}")
        if type(value) is not int or value == 0 or (a >= 0 and value < 0):
            raise ValueError(f"Invalid entry at {a}")
        x,y,z = xyz
        key = 25*x + 5*y + z
        if cube[key]:
            raise ValueError(f"Repeated position at {a}")
        cube[key] = value
    lines = []
    for stride1, stride2, stride3 in [(25,5,1), (5,25,1), (1,25,5)]:
        for i,j in product(range(5), repeat=2):
            lines.append(sum(cube[stride1*k + stride2*i + stride3*j] for k in range(5)))
    if sorted(lines) != list(range(a,a+75)):
        raise ValueError(f"Invalid sums at {a}")
    return cube, [lines.index(s) for s in range(a,a+75)]

def load(source=SOURCE):
    raw = source.read_text()
    table = json.loads(raw, object_pairs_hook=unique)
    if set(table) != {str(a) for a in range(-37,26)}:
        raise ValueError("Wrong range of representative starts")
    return {int(k): v for k,v in table.items()}

def witness(table, a):
    if not -99 <= a <= 25:
        raise ValueError("Certified range is -99 through 25")
    if a >= -37:
        return table[a]
    return [[xyz,-v] for xyz,v in table[-74-a]]

def validate(table):
    tests = 0
    for a in range(-99,26):
        entries = witness(table, a)
        check(a, entries)
        corrupted = [[entries[0][0],entries[0][1]+1], *entries[1:]]
        try:
            check(a, corrupted)
        except ValueError:
            tests += 1
        else:
            raise RuntimeError(f"Undetected corruption at {a}")
    return tests

if __name__ == "__main__":
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("--table", type=Path, default=SOURCE)
    args.add_argument("--start", type=int)
    cfg = args.parse_args()
    table = load(cfg.table)
    if cfg.start is not None:
        entries = witness(table, cfg.start)
        check(cfg.start, entries)
        print(json.dumps(entries))
    else:
        n = validate(table)
        print(f"{len(table)} stored starts, {n} cubes and {75*n} line sums checked, {n} corruptions rejected.")
