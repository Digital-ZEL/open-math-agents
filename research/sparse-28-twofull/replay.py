"""Offline check of the one-full-neighbor case. Run from the packet directory."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from tempfile import TemporaryDirectory
from hashlib import sha256
import os
import subprocess
from screen import brute_lists, required, possible
from weights import name, lists

LAST = '1133333+555'
JOBS = int(os.getenv('JOBS', '2'))

def check(condition, label):
    if not condition:
        raise ValueError(label)

def invoke(exe, *args, data=b''):
    p = subprocess.run([exe, *map(str, args)], input=data, check=True, capture_output=True)
    return p.stdout

def table(data, keys):
    rows = [r.split() for r in data.decode().splitlines()]
    check([r[0] for r in rows] == keys, 'missing or reordered key')
    return {r[0]: list(map(int, r[1:])) for r in rows}

def normalized(data):
    words = [tuple(sorted(r.split())) for r in data.splitlines()]
    check(len(set(words)) == len(words) and all(len(w) == 9 for w in words), 'bad word')
    return sorted(words)

def run(folder, pool):
    def build(stem):
        exe = Path(folder).resolve() / stem
        subprocess.run([os.getenv('CXX', 'g++'), '-O3', '-std=c++17', stem+'.cpp', '-o', exe], check=True)
        return stem, exe
    ex = dict(pool.map(build, ['first', 'light', 'padded', 'types', 'extra', 'audit']))
    keys = brute_lists(64)
    check(len(keys) == 151 and keys == sorted(name(*v) for v in lists(64)), 'weight lists')
    text = lambda a: ('\n'.join(a)+'\n').encode()
    screens = table(invoke(ex['first'], 'lists', data=text(keys)), keys)
    check(screens == {k:[possible(k)] for k in keys}, 'initial type test')
    selected = [k for k in keys if screens[k][0]]
    check(len(selected) == 51, 'type-feasible keys')
    a = table(invoke(ex['light'], data=text(selected)), selected)
    b = table(invoke(ex['padded'], 'core10.txt', data=text(selected)), selected)
    for k in selected:
        check(bool(a[k][1]) == bool(b[k][1]) and a[k][2] == b[k][2], 'light graph '+k)
    todo = [k for k in selected if a[k][1]]
    gold = Path('expected.txt').read_text().splitlines()
    expected = {r.split()[0]:r for r in gold}
    check(sorted(expected) == todo and len(todo) == len(gold) == 11, 'light coverage')
    print('151 weight lists, 51 type-feasible lists, 11 light cases', flush=True)
    def evaluate(exe, k, r, raw, maxima):
        # Partition by the exact U description. All original light layers
        # for a given U word must stay together for the signature count.
        shards = {}
        for row in raw.splitlines(True):
            sig = []
            for col in row.split():
                cnt = tuple(c-48 for c in col[4:8])
                n = sum(cnt)
                sig.append((n, min(n, col[0]-48), *cnt))
            bucket = sha256(bytes(i for t in sorted(sig) for i in t)).digest()[0] % 64
            shards.setdefault(bucket, bytearray()).extend(row)
        def solve(chunk):
            out = invoke(exe, k, r, data=chunk).decode().strip()
            head, tail = out.split('|')
            fields = head.split()
            check(fields[:2] == [k,str(r)], 'key mismatch')
            return list(map(int, fields[2:])), list(map(int, tail.split()))
        results = list(pool.map(solve, shards.values() or [b'']))
        def total(i, use_max):
            cols = zip(*(v[i] for v in results), strict=True)
            return [max(c) if j in use_max else sum(c) for j,c in enumerate(cols)]
        return ' '.join(map(str, [k,r,*total(0,set()),'|',*total(1,maxima)]))
    def task(k):
        r = required(list(map(int,k.split('+')[0])),a[k][2]) if k != LAST else 10
        x = invoke(ex['types'], k)
        y = invoke(ex['first'], k)
        check(normalized(x) == normalized(y), 'multisets '+k)
        # Both traversals consume the same multiset collection in their own order.
        p = evaluate(ex["extra"], k, r, x, {1,3})
        q = evaluate(ex["audit"], k, r, y, {2})
        check(p == expected[k], 'reference count '+k)
        u,v = p.split('|')
        w,z = q.split('|')
        counts = list(map(int,v.split()))
        other = list(map(int,z.split()))
        check(u.split() == w.split() and int(u.split()[3]) == len(x.splitlines()), 'prefix counts '+k)
        check(counts[:1]+counts[2:5] == other[:4], 'matrix totals '+k)
        check(not counts[4] if k != LAST else counts[4] == 616 and counts[6] == 0, 'survivor '+k)
        check(other[-1] == 0, 'independent survivor '+k)
        print(k, counts[0], 'matrices, zero survivors', flush=True)
    for k in todo:
        task(k)

if __name__ == '__main__':
    with TemporaryDirectory() as folder, ThreadPoolExecutor(JOBS) as pool:
        run(folder, pool)
