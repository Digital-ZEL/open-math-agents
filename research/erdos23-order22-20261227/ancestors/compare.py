from pathlib import Path
if not __debug__:raise RuntimeError
def read(name):return list(map(int,Path(name+'.actual').read_text().split()))
parents=[];leaves=[]
for r in read('roots'):
 sub=[];hits=[]
 for line in Path(f'{r}.seen').read_text().splitlines():
  t,m=line.split();m=int(m)
  assert t in ['P','F'] and m%(1<<55)==r
  (sub if t=='P' else hits).append(m)
 assert len(sub)==len(set(sub)) and len(hits)==len(set(hits)) and hits
 assert all(m%(1<<66) in sub for m in hits)
 parents+=sub;leaves+=hits
 print(r,len(sub),len(hits))
assert sorted(parents)==read('parents') and sorted(leaves)==read('terminal')
