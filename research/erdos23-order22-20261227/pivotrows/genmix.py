counts={(n,m):k for l in open("../descent/plain.out") for n,m,k,t in [map(int,l.split())]}
from pathlib import Path as P
from ast import literal_eval
names=[]
degree={int(line.split()[1]) for line in P('degree.txt').read_text().splitlines()}
tight=[]
basic=[]
for n,dec in [(13,'Joint.unpack'),(14,'DirectJoint.unpack')]:
 data=[literal_eval(l) for l in P(f'mix{n}.txt').read_text().splitlines()]
 assert len(data)=={13:1083,14:193}[n] and sorted(set(m for m,_ in data))==[m for m,_ in data]
 blocks=[];block=[];size=0
 for x in data:
  if size>=110:blocks.append(block);size=0;block=[]
  block.append(x);size+=counts[n,x[0]]
 if block:blocks.append(block)
 for j,block in enumerate(blocks):
  name=f'MixProof{n}x{j:02}'
  names.append(name)
  ms=[m for m,l in block]
  module='WideRow' if len(block)==1 and counts[n,ms[0]]>200 else 'TightRows'
  if degree.intersection(ms):
   file=name.replace('MixProof','TightProof')
   tight.append(file)
  else:
   file=name
   module='MixedRows'
   basic.append(file)
  P(file+'.lean').write_text(f'''import {module}
import Direct
/-! Validate a permutation witness for each proposed row. -/
namespace MixProof
open BaseCut PrefixTree PivotRows
set_option maxHeartbeats 32000000
set_option maxRecDepth 32000
def {name} : List Nat := {ms}
theorem {name}_sound :
    ∀ m ∈ {name}, ¬ ∃ H : Matrix {n}, RangeTree.Peak H {21-n} 36 {28+2*n} ∧ PrefixTree.slice H 11 = {dec} m := by
  intro m h
  simp only [{name}, List.mem_cons,List.not_mem_nil, or_false] at h
  rcases h with {"|".join(["rfl"]*len(ms))}
'''+''.join(f'  · exact {module if m in degree else "MixedRows"}.exclude 0 11 rfl ({dec} {m}) {l} (by decide +kernel)\n' for m,l in block)+'''end MixProof
''')
P('more.txt').write_text('\n'.join(names)+'\n')
P('tight.txt').write_text('\n'.join(tight)+'\n')
P('needed.txt').write_text('\n'.join(basic)+'\n')
