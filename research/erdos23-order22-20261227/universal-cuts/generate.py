from pathlib import Path as P
from collections import Counter
import sys
if not __debug__:raise RuntimeError('Enable assertions')
def graph(g):
 n=ord(g[0])-63
 assert n in [13,14]
 data=''.join(f'{ord(c)-63:06b}' for c in g[1:])
 p=0;D=[0]*n
 for j in range(n):
    for i in range(j):
        if data[p]=='1':D[i]|=1<<j;D[j]|=1<<i
        p+=1
 assert len(data)-p<6 and '1' not in data[p:]
 assert all(not (D[i]&D[j]) for j in range(n) for i in range(j) if D[i]>>j&1)
 return D
def check(line):
 g,k,*a=line.split()
 D=graph(g);n=len(D);r=21-n;allbits=(1<<n)-1
 assert k in ['0','2'] and len(a)%2==0
 cuts=[(int(s[1:]),int(w)) for s,w in zip(a[::2],a[1::2]) if s.startswith('S')]
 assert 2*len(cuts)==len(a) and cuts and all(0<s<=allbits and w>0 for s,w in cuts)
 # Every maximal independent set is a maximal clique in the complement.
 out=[]
 def extend(M,L,X):
    if not L|X:out.append(M);return
    p=((L|X)&-(L|X)).bit_length()-1
    choices=L&(D[p]|(1<<p))
    while choices:
        bit=choices&-choices
        v=bit.bit_length()-1;choices-=bit
        L-=bit
        extend(M|bit,L&~D[v],X&~D[v])
        X|=bit
 extend(0,allbits,0)
 assert out
 E=[(1<<i)|(1<<j) for j in range(n) for i in range(j) if D[i]>>j&1]
 assert 18<=len(E)<=27
 margin=sum(w*(18-sum((e&s) in (0,e) for e in E)) for s,w in cuts)
 lo=min(margin-r*sum(w*min((t&s).bit_count(),1+(t&~s).bit_count()) for s,w in cuts) for t in out)
 assert lo>0,(g,lo)
 code=sum(x<<(n*i) for i,x in enumerate(D))
 return f'⟨{code}, {cuts}, {sorted(out)}⟩',len(out),len(cuts),lo
def build(n):
 lines=P(f'weights{n}').read_text().splitlines()
 keys=[s.split()[0] for s in lines]
 assert len(keys)==len(set(keys))==(82 if n==13 else 19569)
 assert set(keys)==set(P('case13' if n==13 else 'all14').read_text().splitlines())
 rows=[];cnt=Counter()
 for line in lines:
    row,j,c,l=check(line)
    rows.append(row);cnt['graphs']+=1;cnt['maximal']+=j;cnt['cuts']+=c;cnt['unit']+=int(l==1)
 print(n,cnt,flush=True)
 P(f'rows{n}').write_text('\n'.join(rows)+'\n')
if __name__=='__main__':
 for n in [13,14]:build(n)
