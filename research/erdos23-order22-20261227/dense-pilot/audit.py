"""Reconcile explicit Lean edge sets with all high-edge prefixes of an inventory."""
from pathlib import Path
from ast import literal_eval
import re, sys, json, hashlib
def need(ok,why):
    if not ok: raise ValueError(why)
def graph(s):
    es=literal_eval('['+s[1:-1]+']')
    need(all(0<=a<b<14 for a,b in es) and len(es)==len(set(es)),'bad edge')
    return set(es)
def mask(es):
    return sum(1<<(j*(j-1)//2+i) for i,j in es)
def audit(text,inventory):
    vals=list(map(int,inventory.splitlines()))
    need(len(vals)==len(set(vals))==92760 and all(0<=x<2**55 for x in vals),'wrong inventory')
    roots={x for x in vals if 27<=x.bit_count()<=28}
    expected=set(roots)
    for x in roots:
        if x.bit_count()==27:
            expected.update(x|(1<<i) for i in range(55,91))
    rows=text.split('def entries : List Bundle := [\n')[1].split(']\n\ntheorem')[0].strip()
    members=[]
    margins=[]
    total=0
    for line in rows.splitlines():
        line=line.rstrip(',')
        match=re.fullmatch(r'⟨(\{[^}]+\}), ⟨(\d+), \[\(126,1\),\(1921,1\)\], (\[[^]]+\])⟩, \[(.*)\]⟩',line)
        need(match is not None,'unrecognized entry')
        edges=graph(match[1])
        members.append(mask(edges))
        need(int(match[2])==sum((1<<(14*a+b))+(1<<(14*b+a)) for a,b in edges),'matrix mismatch')
        independent=[0]
        for i in range(14):
            earlier=sum(1<<a for a,b in edges if b==i)
            independent += [x|(1<<i) for x in independent if x&earlier==0]
        maximal=set()
        for x in sorted(independent,key=int.bit_count,reverse=True):
            if not any(x&y==x for y in maximal): maximal.add(x)
        need(sorted(maximal)==sorted(literal_eval(match[3])),'wrong maximal sets')
        fixed=sum(((s>>a)^(s>>b))&1==0 for a,b in edges for s in [126,1921])
        def slack(t):
            return 36-fixed-7*sum(min((t&s).bit_count(),1+(t&~s).bit_count()) for s in [126,1921])
        margins.append(min(map(slack,independent)))
        need(margins[-1]>0,'cut failure')
        total+=len(independent)
        if match[4]:
            for item in match[4].replace('), ({',')|({').split('|'):
                m=re.fullmatch(r'\(?(\{[^}]+\}), Equiv.swap (\d+) (\d+)\)?',item)
                need(m is not None,'bad hint')
                other=graph(m[1])
                i,j=int(m[2]),int(m[3])
                perm={i:j,j:i}
                need({tuple(sorted((perm.get(a,a),perm.get(b,b)))) for a,b in other}==edges,'permutation mismatch')
                members.append(mask(other))
    need(len(members)==len(set(members)) and set(members)==expected,'family mismatch')
    return dict(roots=sorted(roots),graphs=len(members),reps=len(margins),links=len(members)-len(margins),
                independent_sets=total,minimum_slack=min(margins),inventory_sha256=hashlib.sha256(inventory.encode()).hexdigest())
if __name__=='__main__':
    print(json.dumps(audit(Path('DensePoolPilot.lean').read_text(),Path(sys.argv[1]).read_text()),indent=2))
