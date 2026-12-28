from pathlib import Path as P
import subprocess as sp,concurrent.futures as cf,sys
keys=P('pending.g6').read_text().splitlines()
assert keys==sorted(set(keys)) and len(keys)>0
def propose(i):
 part=keys[i:i+96]
 a=sp.run(['./full'],input='\n'.join(part)+'\n',text=True,capture_output=True,check=True)
 assert [l.split()[0] for l in a.stdout.splitlines()]==part
 return a.stdout
with cf.ThreadPoolExecutor(int(sys.argv[1])) as q:
 with open('weights14','w') as w:
    for s in q.map(propose,range(0,len(keys),96)):w.write(s)
bad=[l for l in P('weights14').read_text().splitlines() if l.split()[1]=='3']
print('unresolved',len(bad),bad[:4])
