from pathlib import Path
for n,f in [(13,'first.w'),(14,'t14.w')]:
    total=0
    worst=None
    for line in Path(f).read_text().splitlines():
        key,_,*terms=line.split()
        assert ord(key[0])-63==n
        bits=''.join(format(ord(t)-63,'06b') for t in key[1:])
        edges=[(1<<i)|(1<<j) for i in range(n) for j in range(i)
               if bits[i*(i-1)//2+j]=='1']
        cuts=[]
        for name,weight in zip(terms[::2],terms[1::2]):
            s=int(name[1:])
            cuts.append((s,int(weight),sum((s&e) in (0,e) for e in edges)))
        assert 18<=len(edges)<=27
        for j in range(1<<n):
            if any(j&e==e for e in edges):continue
            total+=1
            margin=sum(w*(18-loss-(21-n)*min((j&s).bit_count(),1+(j&~s).bit_count())) for s,w,loss in cuts)
            assert margin>0
            worst=margin if worst is None else min(worst,margin)
        assert 18-len(edges)<=0  # empty cut fails even on the empty independent set
    print(n,total,worst)
