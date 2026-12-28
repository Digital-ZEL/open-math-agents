from pathlib import Path as P
from ast import literal_eval
names=[]
for n,dec in [(13,'Joint.unpack'),(14,'DirectJoint.unpack')]:
 data=[literal_eval(l) for l in P(f'data{n}.txt').read_text().splitlines()]
 assert len(data)=={13:191,14:253}[n] and sorted(set(m for m,_ in data))==[m for m,_ in data]
 blocks=[];block=[];size=0
 for x in data:
  if size>=66:blocks.append(block);size=0;block=[]
  block.append(x);size+=1+len(x[1])
 if block:blocks.append(block)
 for j,block in enumerate(blocks):
  name=f'RowProof{n}x{j:02}'
  names.append(name)
  ms=[m for m,l in block]
  P(name+'.lean').write_text(f'''import PivotRows
import Direct
/-! Validate a permutation witness for each proposed row. -/
namespace RowProof
open BaseCut PrefixTree PivotRows
set_option maxHeartbeats 32000000
set_option maxRecDepth 32000
def {name} : List Nat := {ms}
theorem {name}_sound :
    ∀ m ∈ {name}, ¬ ∃ H : Matrix {n}, RangeTree.Peak H {21-n} 36 {28+2*n} ∧ PrefixTree.slice H 11 = {dec} m := by
  intro m h
  simp only [{name}, List.mem_cons,List.not_mem_nil, or_false] at h
  rcases h with {"|".join(["rfl"]*len(ms))}
'''+''.join(f'  · exact PivotRows.exclude 0 11 rfl ({dec} {m}) {l} (by decide +kernel)\n' for m,l in block)+'''end RowProof
''')
P('parts.txt').write_text('\n'.join(names)+'\n')
