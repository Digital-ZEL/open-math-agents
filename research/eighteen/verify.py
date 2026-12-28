"""Verify all finite rows, both signs, tail boundaries and proof records without a solver."""
from hashlib import sha256
from itertools import product
import json
import cubes18 as orders
from cubes18 import HERE
import certs18 as certs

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
      11:(181,1,98,112,126,139,153,166,180,193,207,220,234,247,261,274,288,301,315,328,342,355),
      12:(216,109,123,136,150,163,177,190,204,217,231,244,258,271,285,298,312,325,339,352,366,379,393,406,420),
      13:(253,1,134,148,162,175,189,202,216,229,243,256,270,283,297,310,324,337,351,364,378,391,405,418,432,445,459,472,486,499),
      14:(294,148,162,175,189,202,216,229,243,256,270,283,297,310,324,337,351,364,378,391,405,418,432,445,459,472,486,499,513,526,540,553,567,580),
      15:(337, 1, 176, 190, 204, 217, 231, 244, 258, 271, 285, 298, 312, 325, 339, 352, 366, 379, 393, 406, 420, 433, 447, 460, 474, 487, 501, 514, 528, 541, 555, 568, 582, 595, 609, 622, 636, 649, 663),
      16:(384, 193, 207, 220, 234, 247, 261, 274, 288, 301, 315, 328, 342, 355, 369, 382, 396, 409, 423, 436, 450, 463, 477, 490, 504, 517, 531, 544, 558, 571, 585, 598, 612, 625, 639, 652, 666, 679, 693, 706, 720, 733, 747, 760),
      17:(433, 1, 224, 238, 252, 265, 279, 292, 306, 319, 333, 346, 360, 373, 387, 400, 414, 427, 441, 454, 468, 481, 495, 508, 522, 535, 549, 562, 576, 589, 603, 616, 630, 643, 657, 670, 684, 697, 711, 724, 738, 751, 765, 778, 792, 805, 819, 832, 846, 859),
      18:(486, 244, 258, 271, 285, 298, 312, 325, 339, 352, 366, 379, 393, 406, 420, 433, 447, 460, 474, 487, 501, 514, 528, 541, 555, 568, 582, 595, 609, 622, 636, 649, 663, 676, 690, 703, 717, 730, 744, 757, 771, 784, 798, 811, 825, 838, 852, 865, 879, 892, 906, 919, 933, 946, 960)}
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
    for n,name,encoder in [(18,'Eighteen',certs)]:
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
    assert total==1445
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
    for n,a in [(1,0),(19,0),(11,1.5),(10,False),(10.0,1)]:must_fail(orders.build,n,a)
    print(f'Checked {count} dense cubes and {lines} sums. Rejected {count} wrong starts, {count} altered cells and 5 invalid requests.')
def lifts():
    tight=half=tested=extra=0
    for n in cuts:
        N=3*n*n
        for t in range(-((N-1)//2),N+1):
            cells=orders.build(n,t)
            s=len(cells)
            q=5*N-9*s
            slack=2*N+1-2*t-3*q
            if 2*s==N and t!=0:half+=1
            elif t>0 and 0<=q<=N-9 and slack==0:tight+=1
            elif t>0 and 0<=q<=N-9 and 0<slack<=2:
                try:orders.colors(n,cells)
                except ValueError:continue
                extra+=1
            else:continue
            for a in {t,1-N-t}:
                side,start,arr=orders.lift(n,a,3)
                assert (side,start,len(arr))==(3*n,9*a-4,9*s)
                dense(side,start,arr)
                tested+=1




    assert (half,tight,extra,tested)==(2555,164,346,6130)
    print('Factor three checked on both signs for',half,'half-support seeds,',tight,'tight seeds and',extra,'other seeds.',tested,'dense cubes.')
    for n,a,m,r,b,s in [(18,473,3,54,4253,4527),(17,615,3,51,5531,4167),(16,543,3,48,4883,3690),(15,446,3,45,4010,3222),(14,431,3,42,3875,2835),(14,147,3,42,1319,2646),(13,377,3,39,3389,2448),(12,122,3,36,1094,1953),(12,108,3,36,968,1944),(6,41,3,18,365,495),(12,122,5,60,3038,5425),(12,297,3,36,2669,2070),(12,297,5,60,7413,5750),(12,297,1,12,297,230)]:
        side,start,arr=orders.lift(n,a,m)
        assert (side,start,len(arr))==(r,b,s)
        dense(side,start,arr)
        must_fail(dense,side,start+1,arr)
    for params in [(12,122,2),(12,122,0),(12,0,3),(12,-431,3),(12,297,7),(12,121,5)]:
        must_fail(orders.lift,*params)
    print('Lift examples and negative controls passed.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    receipts()
    import band19
    for i,(lo,hi,s) in enumerate(band19.bands,1):
        m=f'Band19Part{i}'
        assert band19.generate(i)==(HERE/(m+'.lean')).read_text()
        check_record(m,'NumberCube.'+m+'.sharp')
        for t in range(lo,hi+1):
            for a in (t,-1082-t):
                cells=orders.build(19,a)
                assert len(cells)==s
                dense(19,a,cells)
                must_fail(dense,19,a+1,cells)
                p,v=cells[0]
                must_fail(dense,19,a,[(p,v+1)]+cells[1:])
    for t in (791,832,-1873,-1914):must_fail(orders.build,19,t)
    print('Verified 80 side-nineteen cubes.')
    test()
    lifts()
