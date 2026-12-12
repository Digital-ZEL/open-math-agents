"""Fail on incomplete shards, missing spill rows, crashes, or a single unresolved row."""
import argparse, collections, hashlib, json, re, subprocess, pathlib, concurrent.futures
from pathlib import Path

def close_one(key):
    n,i=key
    def f(ext):return Path(f'main/{n}-{i}.{ext}')
    log=f('log').read_text()
    assert f'n={n} e=18-{n*(20-n)//2} class={i}/128' in log and f'D{20-n} ' in log
    match=re.findall(r'^>Z (\d+) graphs generated',log,re.M)
    assert len(match)==1
    count=int(match[0])
    assert count==int(f('ok').read_text())
    a=list(map(int,f('cnt').read_text().split()[:10]))
    assert len(a)==10 and sum(a)==count and a[0]==a[8]==0 and min(a)>=0
    data=f('left').read_bytes()
    assert data.count(b'\n')==a[9] and len(data.splitlines())==a[9]
    sha=hashlib.sha256(data).hexdigest()
    cache=f('recheck')
    build=hashlib.sha256(Path('finish').read_bytes()).hexdigest()
    if not cache.exists() or cache.read_text().splitlines()[:2]!=[sha,build]:
        p=subprocess.run(['./finish',str(n)],input=data,capture_output=True,check=True)
        assert not p.stdout
        cache.write_text(sha+'\n'+build+'\n'+p.stderr.decode())
    r=re.fullmatch(r'(\d+) graphs; (\d+) nodes; max (\d+); unresolved 0',cache.read_text().splitlines()[2])
    assert r and int(r[1])==a[9]
    return dict(order=n,shard=i,graphs=count,counts=a,spill_sha256=sha,nodes=int(r[2]),peak=int(r[3]))

def main():
    if not __debug__:raise SystemExit('Do not disable Python assertions')
    ap=argparse.ArgumentParser()
    ap.add_argument('--partial',action='store_true')
    args=ap.parse_args()
    keys=[(n,i) for n in (14,15) for i in range(128)]
    if args.partial:keys=[(n,i) for n,i in keys if Path(f'main/{n}-{i}.ok').is_file()]
    with concurrent.futures.ThreadPoolExecutor(2) as pool: rows=list(pool.map(close_one,keys))
    totals={}
    for n in [14,15]:
        block=[r for r in rows if r['order']==n]
        if not block: continue
        cnt=[sum(r['counts'][j] for r in block) for j in range(10)]
        total=sum(cnt)
        totals[str(n)]=dict(degree=21-n,shards=len(block),graphs=total,forced=cnt[1],
            coverage=cnt[2],one_cut=cnt[3],two_cuts=cnt[4],three_or_four=cnt[5],
            impossible_pair=cnt[6],branch=cnt[7],second_pass=cnt[9],
            second_pass_nodes=sum(r['nodes'] for r in block),peak=max(r['peak'] for r in block))
        if not args.partial:
            assert len(block)==128
            expected=Path('expected.json')
            if expected.exists():assert total==json.loads(expected.read_text())[str(n)]
    result={'scope':'partial diagnostic' if args.partial else 'all 256 generator classes, conditional on nauty and checker correctness','totals':totals,'shards':rows}
    print(json.dumps(totals,indent=2))
    Path('partial.json' if args.partial else 'verified.json').write_text(json.dumps(result,indent=2)+'\n')
if __name__=='__main__':main()
