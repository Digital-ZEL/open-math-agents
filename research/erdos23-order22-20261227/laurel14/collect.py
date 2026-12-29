from pathlib import Path as P
import json
data=json.loads(P('cases.json').read_text())
assert len(data)==24
names=['LaurelBlock%03d'%i for i in range(8)]
s=''.join('import '+n+'\n' for n in names)
def tree(names,suffix,op):
 if len(names)==1:return names[0]+suffix
 mid=len(names)//2
 return '('+op(tree(names[:mid],suffix,op),tree(names[mid:],suffix,op))+')'
s+="""
namespace LaurelMasks
set_option maxHeartbeats 30000000
set_option maxRecDepth 32000
def Good (xs : List Nat) := ∀ m ∈ xs, ¬ ∃ H : BaseCut.Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = DirectJoint.unpack m
theorem join {xs ys : List Nat} (a : Good xs) (b : Good ys) : Good (xs ++ ys) := by
  intro m h
  exact (List.mem_append.mp h).elim (a m) (b m)
def masks := """+tree(names,'.roots',lambda a,b:a+' ++ '+b)+"""
theorem reject : Good masks :=
  """+tree(names,'.exclude',lambda a,b:'join '+a+' '+b)+"""
end LaurelMasks
"""
P("LaurelMasks.lean").write_text(s)
