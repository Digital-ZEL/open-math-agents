"""Check a minimum-margin example from each root with the installed Math Harness."""
import json,os,subprocess,sys
from pathlib import Path as P
if not __debug__:raise RuntimeError
def check(g,c):
 b=json.dumps(dict(graph6=g,cuts=c)).encode()
 cmd=[sys.executable,'-B',str(P(os.environ['H'])/'scripts/harness.py'),'workflow','weighted-cut','--input','-']
 return json.loads(subprocess.check_output(cmd,input=b))['result']
best={}
for line,margin in zip(P('all.actual').read_text().splitlines(),P('margins.actual').read_text().splitlines(),strict=True):
 g,_,*a=line.split()
 m,_,_,d,_=map(int,margin.split())
 k=m%(1<<55)
 if k not in best or d<best[k][0]:
  best[k]=d,m,g,[[int(s[1:]),int(w)] for s,w in zip(a[::2],a[1::2],strict=True)]
assert len(best)==64
results=[]
for r,(d,m,g,c) in sorted(best.items()):
 good=check(g,c)
 assert good['status']=='pass' and good['minimum_margin']==d
 bad=check(g,[[1,1]])
 assert bad['status']=='fail' and bad['minimum_margin']<=0
 results.append(dict(root=r,mask=m,graph6=g,cuts=c,pass_margin=d,control_margin=bad['minimum_margin']))
P('probes.actual').write_text(json.dumps(results,indent=1)+'\n')
print(len(results),'paired checks passed')
