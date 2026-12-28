from pathlib import Path
import json
if not __debug__:raise RuntimeError
def cols(name):
 return list(zip(*(list(map(int,l.split())) for l in Path(name+'.out').read_text().splitlines()),strict=True))
m,c,x,t,d=cols('margins')
p,a,b,u=cols('children')
assert (len(m),sum(c),sum(x),sum(t),min(d),d.count(1))==(87,948,1536,19392,1,4)
assert (len(p),sum(a),sum(b),sum(u),u.count(0),p[u.index(0)])==(79,3045,87,2958,1,47853302990573353035)
assert all(i==j+k for i,j,k in zip(a,b,u))
def eq(values,total):return ' + '.join(map(str,(sum(values[i:i+10]) for i in range(0,len(values),10))))+' = '+str(total)
goal=' ∧ '.join([eq(t,19392),eq(a,3045),eq(b,87),eq(u,2958),'3045 = 87 + 2958'])
Path('goal.json').write_text(json.dumps({'goal':goal})+'\n')
