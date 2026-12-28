"""Check the finite part of the side-23 result. Python 3, standard library."""
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent


def minimum(a):
    if type(a) is not int:
        raise ValueError("An integer start is required")
    t = max(a, -1586-a)
    if t <= 0:
        return 793
    if t == 404:
        return 795
    return max(794, 882 - max(0, (3184-2*t)//27))


def check(cells, a):
    if len(cells) != minimum(a):
        raise ValueError("wrong support")
    cube = [0]*12167
    for p, v in cells:
        if type(p) is not int or not 0 <= p < len(cube) or cube[p]:
            raise ValueError("invalid or repeated position")
        if type(v) is not int or not v:
            raise ValueError("a nonzero integer is required")
        cube[p] = v
    sums = []
    for i in range(23):
        for j in range(23):
            b = 529*i + 23*j
            sums.append(sum(cube[b:b+23]))
            b = 529*i+j
            sums.append(sum(cube[b:b+529:23]))
            sums.append(sum(cube[23*i+j::529]))
    if sorted(sums) != list(range(a, a+1587)):
        raise ValueError("incorrect line sums")


def main():
    rows = json.loads((HERE/"side23.json").read_bytes())
    if [t for t, _ in rows] != list(range(-793,1579)):
        raise ValueError("missing or reordered row")
    if len(sys.argv) == 2:
        a = int(sys.argv[1])
        t = max(a, -1586-a)
        if t >= 1579:
            sys.exit("The uniform construction applies here. See README.md.")
        cells = [[p, v if a == t else -v] for p, v in rows[t+793][1]]
        check(cells, a)
        print(json.dumps([[[p//529,p//23%23,p%23],v] for p,v in cells],separators=(',',':')))
        return
    count = 0
    for t, row in rows:
        for sign, a in ((1,t),(-1,-1586-t)):
            cells = [[p, sign*v] for p,v in row]
            check(cells, a)
            for start in [a+1, a]:
                if start == a:
                    cells[0][1] += 1 if cells[0][1] > 0 else -1
                try:
                    check(cells, start)
                except ValueError:
                    continue
                raise RuntimeError("invalid control accepted")
            count += 1
    print(len(rows), "rows,", count, "arrays,", count*1587, "line sums.")
    print("Rejected", count, "wrong starts and", count, "altered cells.")


if __name__ == "__main__":
    main()
