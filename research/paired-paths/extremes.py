"""Replay the signed endpoints on side five and test the incidence conclusions."""
import json
from staircase import ROOT, require
from structure import profile
from audit import dense


def replay(cells, t, high):
    lines, hidden, visible = profile(5, t, cells)
    dense(5, t, cells)
    dense(5, -74-t, [[p,-w] for p,w in cells])
    require(len(hidden) == 2 and len(visible) == 36 and
            max(map(len, lines.values())) == 2, "line sizes")
    require(all(len(hidden.intersection(ids)) <= 1 for ids in lines.values()), "common line")
    e = 26-t
    Z = 9+11*e
    lo, hi = -(Z//2), Z-3
    k = len(visible)
    P = k*(2*t+k-1)//2
    D = sum(visible)-P
    y, x = sorted(hidden, key=lambda i: cells[i][1], reverse=high)
    wy, wx = cells[y][1], cells[x][1]
    require(wy == (hi if high else lo), "endpoint")
    require(D >= 0 and D+wx+wy == Z, "budget")
    require(2*D+3*wx >= 9 and 2*D+3*wy >= 9, "second difference")
    require(cells[y][0] == ([1,1,1] if high else [0,0,0]), "endpoint position")
    def neighbors(i):
        result = {j for ids in lines.values() if i in ids for j in ids if i != j}
        require(len(result) == 3 and result.isdisjoint(hidden), "neighbors")
        return result
    X, Y = neighbors(x), neighbors(y)
    common = len(X & Y)
    require(common <= 2, "corner count")
    A = set(visible)
    for i in Y:
        A.remove(cells[i][1])
        A.add(cells[i][1]+wy)
    require(len(A) == k and sum(A)-P == D+3*wy, "three substitutions")
    free = X-Y
    for i in free:
        v = cells[i][1]
        require(v in A and v+wx not in A and v+wx >= t, "unused pair")
    require(sum(A)-P+wx == Z+2*wy, "residual")
    if high:
        require(wx == 3 and D == 0, "upper equality")
        require(sorted(cells[i][1] for i in X) == list(range(t+33,t+36)), "top neighbors")
        require(e != 4 or common == 0, "upper separation")
    else:
        require(common == 2, "lower rectangle")
    return wy, wx, common


def small():
    supports = {}
    for t in range(22,26):
        for direction in ("low","high"):
            cells = json.loads((ROOT/f"Bound-5-{t}-{direction}.json").read_bytes())
            data = replay(cells,t,direction == "high")
            points = [p for p,w in cells]
            require(supports.setdefault(direction,points) == points, "support changed")
            print(t,direction,"endpoint, partner, common neighbors",*data)
    require(supports["low"] != supports["high"], "same support")


if __name__ == "__main__":
    small()
