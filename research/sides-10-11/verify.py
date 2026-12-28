"""Verify all finite rows, both signs, tail boundaries and proof records without a solver."""
from hashlib import sha256
from itertools import product
import json
import solve as orders
from solve import HERE
import tencerts,eleven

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
      9:(121,1,68,82,96,109,123,136,150,163,177,190,204,217,231),
      10:(150,76,90,103,117,130,144,157,171,184,198,211,225,238,252,265,279,292),
      11:(181,1,98,112,126,139,153,166,180,193,207,220,234,247,261,274,288,301,315,328,342,355)}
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

def receipts():
    if (HERE/'SHA256SUMS').exists():
        for row in (HERE/'SHA256SUMS').read_text().splitlines():
            h,f=row.split('  ',1)
            assert digest(HERE/f)==h,f
    total=0
    for n,name,encoder in [(10,'Ten',tencerts),(11,'Eleven',eleven)]:
        raw=json.loads((HERE/f'side{n}.json').read_text())
        assert [x[0] for x in raw]==list(range(encoder.bounds[0],encoder.bounds[-1]))
        for i in range(1,len(encoder.bounds)):
            m=name+str(i)
            text=encoder.generate(i)
            assert text==(HERE/(m+'.lean')).read_text()
            k=text.count('by decide +kernel')
            assert k==encoder.bounds[i]-encoder.bounds[i-1]
            total+=k
            check_record(m,'NumberCube.'+m+'.attained')
        check_record(name,'NumberCube.'+name.lower()+'_all')
    assert total==977
    print('Regenerated',total,'finite certificates. Run Lean separately for kernel replay.')

def test():
    count=lines=0
    for n,(base,*steps) in cuts.items():
        N=3*n*n
        first=-(N//2) if N%2 else 1-N//2
        for t in [*range(first,N+2),10**40]:
            for a in {t,1-N-t}:
                cells=orders.build(n,a)
                assert len(cells)==base+sum(x<=t for x in steps)
                dense(n,a,cells)
                count+=1
                lines+=N
                must_fail(dense,n,a+1,cells)
                p,v=cells[0]
                must_fail(dense,n,a,[(p,v+1)]+cells[1:])
    for n,a in [(1,0),(12,0),(11,1.5),(10,False),(10.0,1)]:must_fail(orders.build,n,a)
    print(f'Checked {count} dense cubes and {lines} sums. Rejected {count} wrong starts, {count} altered cells and 5 invalid requests.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    receipts()
    test()
