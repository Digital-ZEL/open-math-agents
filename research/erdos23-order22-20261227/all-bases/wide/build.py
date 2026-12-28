from pathlib import Path as P
from generate import check
import sys
def make(lines,k):
 rows=[check(line)[0] for line in lines]
 name=f'HighDegreeB{k:04}'
 data=f'''import Masks14
namespace Core14.HighDegree
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def {name} : List Row := [
'''+',\n'.join(rows)+f''']
theorem {name}_ok : {name}.all Quick14.good = true := by decide +kernel
end Core14.HighDegree
'''
 p=P(name+'.lean')
 if p.exists():assert p.read_text()==data
 else:p.write_text(data)
 return name,rows
def writeall():
 lines=P('weights14').read_text().splitlines()
 assert sorted(line.split()[0] for line in lines)==P('pending.g6').read_text().splitlines()
 assert len(lines)==len(set(line.split()[0] for line in lines)) and lines
 names=[];rows=[]
 for i in range(0,len(lines),96):
    name,part=make(lines[i:i+96],i//96)
    names.append(name);rows+=part
 P('rows14').write_text('\n'.join(rows)+'\n')
 a=[f'import {name}' for name in names]+['namespace Core14.HighDegree','set_option maxRecDepth 120000','set_option maxHeartbeats 500000000']
 def combine(ns,k):
    if len(ns)==1:return ns[0]
    i=len(ns)//2
    x=combine(ns[:i],k+'L');y=combine(ns[i:],k+'R')
    a.append(f'def {k} := {x} ++ {y}')
    a.append(f'theorem {k}_ok : {k}.all Quick14.good = true := by\n  rw [{k}, List.all_append, {x}_ok, {y}_ok]; rfl')
    return k
 t=combine(names,'block')
 a.append(f'''def table := {t}
theorem table_ok : table.all Quick14.good = true := {t}_ok
theorem count : table.length = {len(lines)} := by decide +kernel
end Core14.HighDegree''')
 P('HighDegreeTable.lean').write_text('\n'.join(a)+'\n')
 print(len(names),'batches',len(lines),'entries')
if __name__=='__main__':writeall()
