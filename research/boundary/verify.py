"""Verify all finite rows, both signs, tail boundaries and proof records without a solver."""
from hashlib import sha256
from itertools import product
import json
import orders
from orders import HERE
from pack_rows import generate

def digest(p):return sha256(p.read_bytes()).hexdigest()
def check_record(name,theorem):
    src=HERE/(name+'.lean')
    data=json.loads((HERE/(name+'.receipt.json')).read_text())
    obj=data['reviewed_replay']
    manifest=HERE/(name+'.json')
    assert data['indexed'] and obj['verdict']=='pass' and obj['unexpected_axioms']==[]
    assert set(obj['axioms'])=={'Classical.choice','propext','Quot.sound'}
    assert digest(manifest)==obj['manifest_sha256']
    m=json.loads(manifest.read_text())
    assert m['theorem']==obj['theorem']==theorem
    assert m['statement_sha256']==obj['statement_sha256']==sha256(obj['statement'].encode()).hexdigest()
    assert m['modules']==[dict(name=name,sha256=digest(src))]
    assert all(obj['modules'][0][k]==v for k,v in m['modules'][0].items())
    print('Matched Math Harness record',data['library_id'],theorem,flush=True)

def must_fail(f,*args):
    try:f(*args)
    except (ValueError,AssertionError):return
    raise AssertionError('Invalid case accepted')

# The first entry is the minimum. The remaining entries give each increase.
cuts={2:(6,3),3:(14,1),4:(24,13,26,39),5:(37,1,26,40,53,67),
      6:(54,28,42,55,69,82,96),
      7:(73,1,44,58,72,85,99,112,126,139),
      8:(96,49,63,76,90,103,117,130,144,157,171,184),
      9:(121,1,68,82,96,109,123,136,150,163,177,190,204,217,231)}
def dense(n,a,cells):
    grid=[[[0]*n for _ in range(n)] for _ in range(n)]
    for p,v in cells:
        x,y,z=p
        assert all(type(i)==int and 0<=i<n for i in p)
        assert type(v)==int and v and not grid[x][y][z]
        grid[x][y][z]=v
    sums=[]
    for i,j in product(range(n),repeat=2):
        sums.extend([sum(grid[i][j]),sum(grid[i][k][j] for k in range(n)),sum(grid[k][i][j] for k in range(n))])
    assert sorted(sums)==list(range(a,a+3*n*n))

def test():
    if (HERE/'SHA256SUMS').exists():
        for row in (HERE/'SHA256SUMS').read_text().splitlines():
            h,f=row.split('  ',1)
            assert digest(HERE/f)==h,f
    total=lines=witnesses=0
    for n,(base,*steps) in cuts.items():
        N=3*n*n
        first=-(N-1)//2 if N%2 else 1-N//2
        if n>=6:
            end={6:68,7:138,8:183,9:149}[n]
            name=f'Span{n}'
            src=generate(n)
            assert src==(HERE/(name+'.lean')).read_text()
            raw=json.loads((HERE/f'side{n}.json').read_text())
            assert [x[0] for x in raw]==list(range(first,end+1))
            assert src.count('by decide +kernel')==len(raw)
            witnesses+=len(raw)
            check_record(name,'NumberCube.'+name+'.complete')
        for t in [*range(first,N+2),10**40]:
            for a in {t,1-N-t}:
                cells=orders.build(n,a)
                assert len(cells)==base+sum(x<=t for x in steps)
                dense(n,a,cells)
                total+=1
                lines+=N
                must_fail(dense,n,a+1,cells)
                p,v=cells[0]
                must_fail(dense,n,a,[(p,v+1)]+cells[1:])
    for n,a in [(1,0),(10,0),(6,1.5),(6,False),(8.0,1)]:must_fail(orders.build,n,a)
    check_record('Odd','NumberCube.OddEdge.exclusion')
    check_record('Orders','NumberCube.orders')
    print(f'Regenerated {witnesses} Lean witnesses. Rebuilt {total} dense cubes and {lines} line sums.')
    print(f'Rejected {total} wrong starts, {total} altered cells and 5 invalid requests.')
    print('This checks recorded proof identities. Replay the Lean modules separately.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    test()
