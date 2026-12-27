"""Verify two independent H2 tables and the exact arithmetic interval count."""
import argparse,csv,json,math,hashlib
from pathlib import Path
from split import summary,f,brute,fast,classify
from residual import tests
from ledger import require
from escape.test import walk
root=Path(__file__).resolve().parent
B=10**9
spec={'escape':('escape','lo hi lower_band higher_value steps longest seed witness'.split()),
      'classify':('check',['lo','hi']+[f'k{k}_{t}' for k in range(2,64) for t in ('covered','interrupted')])}
def member(n):
    t=math.isqrt(n//2)+1
    m=n-t*t
    q=math.isqrt(n)
    return bool(n%2 and q>=5 and q%2 and math.isqrt(f(n))%2 and f(m)!=n)
def audit(e,c,exact):
    require(len(e)==len(c)>0,'mismatched or empty records')
    by_k={};down=up=steps=longest=seed=witness=0
    for i,(x,y) in enumerate(zip(e,c)):
        a,b,d,u,s,m,n,w=x
        require(a==i*B+1 and b==(i+1)*B and y[:2]==[a,b] and len(y)==126,'bounds',i)
        require(min(d,u,*y[2:])>=0 and 0<d+u==sum(y[2:])<=B//2,'coverage',i)
        require(d+u<=s<=m*(d+u) and 0<m<10**6 and a<=n<=b,'diagnostics',i)
        require(member(n) and walk(n)==(m,w),'escape witness',n)
        down+=d;up+=u;steps+=s
        if m>longest:longest,seed,witness=m,n,w
        for k in range(2,64):
            v,z=y[2*k-2:2*k]
            if v+z:
                r=by_k.setdefault(k,dict(k=k,covered=0,interrupted=0))
                r['covered']+=v;r['interrupted']+=z
    t=sorted(by_k.values(),key=lambda r:r['k'])
    require(b==exact['through'] and down+up==exact['h2'],'input total')
    require(t==exact['by_k'],'by-run counts')
    require(all(sum(row[key] for row in t)==exact[key] for key in ['covered','interrupted']),'split totals')
    return dict(through=b,blocks=len(e),h2=down+up,lower_band=down,higher_value=up,
        steps=steps,longest=longest,seed=seed,witness=witness,witness_checks=len(e),
        covered=exact['covered'],interrupted=exact['interrupted'])
def read(name,dest):
    with (dest/(name+'.csv')).open() as src:
        it=csv.reader(src)
        require(next(it)==spec[name][1],'fields',name)
        return [list(map(int,row)) for row in it]
def collect(dest,limit,exact):
    tables=[];versions={}
    for name,(exe,header) in spec.items():
        base=root/name
        p=base/'runs'/exe
        meta=versions[name]=json.loads((p/'version.json').read_text())
        require(meta['block']==B and meta['source']==hashlib.sha256((base/(exe+'.cpp')).read_bytes()).hexdigest()
            and meta['binary']==hashlib.sha256((base/exe).read_bytes()).hexdigest(),'version',name)
        rows=[]
        for i in range(limit):
            row=(p/f'{i:06}.csv').read_text().strip().split(',')
            rows.append(list(map(int,row)))
        tables.append(rows)
    result=audit(*tables,exact)
    dest.mkdir(exist_ok=True,parents=True)
    for name,rows in zip(spec,tables):
        with (dest/(name+'.csv')).open('w') as dst:
            w=csv.writer(dst,lineterminator='\n');w.writerow(spec[name][1]);w.writerows(rows)
    for name,data in [('h2',result),('h2_versions',versions)]:
        (dest/(name+'.json')).write_text(json.dumps(data,indent=2)+'\n')
    return result
def verify(dest,exact):
    e,c=[read(name,dest) for name in spec]
    result=audit(e,c,exact)
    require(result==json.loads((dest/'h2.json').read_text()),'mismatch')
    x=e[0].copy();x[-1]+=1
    y=c[0].copy();y[2]+=1;y[3]-=1
    for u,v in [(e[1:],c[1:]),([x]+e[1:],c),(e,[y]+c[1:]),(e,c[:-1])]:
        try:audit(u,v,exact)
        except ValueError:continue
        raise RuntimeError('negative control accepted')
    return result
if __name__=='__main__':
    require(__debug__,'enable assertions')
    p=argparse.ArgumentParser()
    p.add_argument('--collect',type=int,metavar='BLOCKS')
    p.add_argument('--recount',action='store_true')
    p.add_argument('folder',type=Path,nargs='?',default=root/'ledger')
    args=p.parse_args()
    tests()
    for n in [1,24,25,26,55,101,197,313,999,1001,99999,1000001]:
        require(brute(n)==fast(n),'small exact check',n)
    require(classify(313)[1]=='interrupted' and member(313),'skipped band example')
    exact=json.loads((root/'split.json').read_text())
    if args.collect:
        if args.collect*B!=exact['through']:exact=summary(args.collect*B)
        print(collect(args.folder,args.collect,exact))
    else:
        if args.recount:require(exact==summary(exact['through']),'interval check')
        print(verify(args.folder,exact))
