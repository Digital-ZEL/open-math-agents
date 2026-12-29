from functools import lru_cache
from trees import TABLE
from inverse import verify_endpoint,single_piece
def _endpoint_table():return TABLE

@lru_cache(2)
def _pair_index(limit):
    first,last={},{}
    for r in range(1,limit):
        for i,b in enumerate(_endpoint_table()):
            if r<b['q'] or b['parity'] not in (None,r%2):continue
            for j in range(len(b['templates'])):
                h=2*((b['slope']*r+1)//2+b['lo']+j)-1
                if h<=r:continue
                row=(r,i,j)
                first.setdefault(h,[]).append(row)
                last.setdefault(h+24*r,[]).append(row)
    return first,last

@lru_cache(2)
def _pair_boxes(limit):
    from fractions import Fraction as F
    bounds={}
    for b in _endpoint_table():
        c=b['slope']
        for p in (0,1):
            if b['parity'] not in (None,p):continue
            r=max(limit,b['q'])
            r+=(r-p)%2
            for j in (b['lo'],b['hi']):
                h=max(0,c*r+2*j-1+c*r%2)
                bounds.setdefault(c,[]).extend([F(h,h+24*r),F(c,24+c)])
    out=[]
    for u in bounds.values():
        for v in bounds.values():
            a,b=min(u)*min(v),max(u)*max(v)
            if b*125>1 and a*25<1:out.append((a,b))
    merged=[]
    for a,b in sorted(out):
        if merged and a<=merged[-1][1]:
            merged[-1]=(merged[-1][0],max(merged[-1][1],b))
        else:merged.append((a,b))
    return tuple((a.numerator,a.denominator,b.numerator,b.denominator) for a,b in merged)

def pair_test(q,t,limit=1024):
    """Return a checked certificate, a family exclusion or None for unresolved."""
    if type(q)!=int or type(t)!=int or q<1 or t<1:return None
    if type(limit)!=int or not 2<=limit<=4096:raise ValueError('invalid cutoff')
    x=2*t-1
    z=24*q+x
    if not 25*x<z<125*x:return None
    table=_endpoint_table()
    def yes(pieces):
        verify_endpoint(table,q,t,pieces)
        return dict(member=True,pieces=pieces)
    one=single_piece(table,q,t)
    if one:return yes(one)
    for end,idx in enumerate(_pair_index(limit)):
        coord=z if end else x
        for key,rows in idx.items():
            if coord%key:continue
            w=coord//key
            for r,i,j in rows:
                u=q-w*r
                if u<=0:continue
                a=t if end else t+12*w*r
                if a>3*u:continue
                other=single_piece(table,u,a)
                if other:
                    piece=((r,i,j,w),)
                    return yes(other+piece if end else piece+other)
    if 2*limit<=q and any(a*z<=b*x and d*x<=c*z for a,b,c,d in _pair_boxes(limit)):
        return None
    return dict(member=False)

if __name__=='__main__':
    import json,sys
    k,t=map(int,sys.argv[1:])
    if k<3:raise ValueError
    print(json.dumps(pair_test(k*k,t)))
