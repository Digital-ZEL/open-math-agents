from packets import *
from seeds import check_seed
if not __debug__:raise ValueError('enable assertions')
for band in TABLE:
    for j in range(len(band['templates'])):check_seed(band,j)
count=0
for s in range(12):
    v=(54-s+11)//12
    t=12*v+s
    for f in BASES:
        c=(f-1)*v+FIRST[f][s]
        assert f*t+8<=12*c+t+8*f and 12*(c+f)+t+2<=f*t+14*f
        for d in range(f):
            count+=1
            a,b=1,0
            for p,z in reversed(list(chain(s,f,FIRST[f][s]+d))):
                sl=choices(s,p)[z][2]
                assert p>a and (p-a)%2==0 and sl*(p-a)==24*a
                off=s+12*b-(sl*(z-b)+1)//2
                r=(p-a)*(18+v)+z-b
                assert r>=SEEDS[sl,off,(z-b)%2][0]
                a,b=p,z
            assert (a,b)==(f,FIRST[f][s]+d)
            x=18
            for y,sl in extend(18,t,f,d):
                r=y-x
                assert r>0
                seed(r,t+12*x,sl)
                x=y
            assert x==18*f+c+d
    choices.cache_clear()
print(count,'packet digits',flush=True)
for j in [1,5,10,20,40,60]:
    exps=(j%3+1,1,2,1,j)
    p=prod(f**e for f,e in zip(BASES,exps))
    k=p*6
    top=(12*k*k-11*p)//(5*p-1)
    for t in range(top-26,top+1):build(k*k,t,exps)
print('162 mixed products checked')
