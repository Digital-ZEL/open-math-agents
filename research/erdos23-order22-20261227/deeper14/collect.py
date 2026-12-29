from pathlib import Path as P
import json
data=json.loads(P('cases.json').read_text())
assert len(data)==64
names=['DeepBlock%03d'%i for i in range(16)]
s=''.join('import '+n+'\n' for n in names)
s+="""
namespace Deeper14
def masks := """+' ++ '.join(n+'.roots' for n in names)+"""
theorem reject (m : Nat) (h : m ∈ masks) :
    ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m := by
  simp only [masks,List.mem_append] at h
"""
for n in names[:0:-1]:
 s+='  rcases h with h|last\n  case inr => exact '+n+'.exclude m last\n'
s+='  exact DeepBlock000.exclude m h\nend Deeper14\n'
P('Deeper14.lean').write_text(s)
