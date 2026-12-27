"""Join only the consecutive matching prefix. Recheck every reported record witness."""
from pathlib import Path
import argparse,hashlib,json,csv,math,sys

root=Path(__file__).resolve().parent
B=100_000_000
fields='lo hi starts steps stop_sum_mod_2_64 peak peak_at longest longest_at'.split()
def require(b,*msg):
    if not b:raise ValueError(msg)
def run(n):
    x=n;top=0
    for j in range(1,1_000_001):
        x=x//2 if x%2==0 else x+(1+math.isqrt(x))**2
        top=max(x,top)
        if x<n or x==11:return x,j,top
    raise OverflowError(n)
def audit(drows,rrows):
    a=b=steps=count=peak=longest=0
    best=slow=0
    chosen=[]
    require(len(drows)==len(rrows)>0,'length mismatch')
    for i,(d,r) in enumerate(zip(drows,rrows)):
        require(len(d)==9 and d==r,'scan disagreement',i)
        a,b,c,j,s,m,w,l,v=d
        require(a==1+B*i and b==B*(i+1) and c==B//2-2*(i==0),'gap or count',i)
        require(0<=s<2**64 and c<=j<=l*c and 1<=l<=1000000 and b-1<=m<2**127,'bad diagnostics',i)
        require(a<=w<=b and a<=v<=b and w%2 and v%2 and w not in (1,11) and v not in (1,11),'bad input witness',i)
        require(run(w)[2]==m and run(v)[1]==l,'failed witness',i,w,v)
        if m>peak: peak=m;best=w
        if l>longest:longest=l;slow=v
        steps+=j;count+=c
        if (i+1)%100==0:chosen.append([b,l,m])
    require(count==b//2-2,'start total')
    return dict(through=b,blocks=len(drows),odd_nonterminals=count,elementary_steps=steps,
        peak=peak,peak_at=best,longest=longest,longest_at=slow,witness_checks=2*len(drows))
def collect(where,cap):
    dest=Path(where);dest.mkdir(parents=True,exist_ok=True)
    versions={};tables={}
    for name in ['direct','reverse']:
        paths={}
        for typ in ['initial','extended']:
            base=root if typ=='initial' else root/'extended'
            path=base/'runs'/name;paths[typ]=path
            meta=json.loads((path/'version.json').read_text())
            require(B==meta['block'],'block size')
            for label,f in [('source',base/(name+'.cpp')),('binary',base/name)]:
                require(hashlib.sha256(f.read_bytes()).hexdigest()==meta[label],f)
            versions[typ+'/'+name]=meta
        rows=[]
        for i in range(cap):
            p=paths['initial' if i<380 else 'extended']/f'{i:06}.csv'
            if not p.exists():break
            rows.append(list(map(int,p.read_text().strip().split(','))))
        tables[name]=rows
    n=min(map(len,tables.values()))
    result=audit(tables['direct'][:n],tables['reverse'][:n])
    for name,rows in tables.items():
        with (dest/(name+'.csv')).open('w') as f:
            w=csv.writer(f,lineterminator='\n');w.writerow(fields);w.writerows(rows[:n])
    (dest/'versions.json').write_text(json.dumps(versions,indent=2)+'\n')
    (dest/'summary.json').write_text(json.dumps(result,indent=2)+'\n')
    return result
def read(p):
    with p.open() as f:
        r=csv.reader(f);require(next(r)==fields,p)
        return [list(map(int,row)) for row in r]
def verify(folder):
    d=Path(folder)
    a,b=[read(d/(s+'.csv')) for s in ['direct','reverse']]
    s=audit(a,b);require(s==json.loads((d/'summary.json').read_text()),'bad summary')
    for broken in [[],a[1:],a[:1]+a,a[:1]+a[2:]]:
        try:audit(broken,broken)
        except ValueError:pass
        else:raise AssertionError('gap accepted')
    x=a[0].copy();x[6]=3
    for u,v in [([x],[x]),([x],a[:1])]:
        try:audit(u,v)
        except ValueError:pass
        else:raise AssertionError('tamper accepted')
    return s
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--collect',type=int,metavar='BLOCKS')
    p.add_argument('folder',nargs='?',default=str(root/'ledger'));a=p.parse_args()
    if a.collect:print(collect(a.folder,a.collect))
    else:print(verify(a.folder))
