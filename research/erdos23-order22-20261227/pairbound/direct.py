from pathlib import Path as P
plain=[tuple(map(int,l.split())) for l in P('plain.out').read_text().splitlines()]
covered=set(map(int,P('masks.txt').read_text().split()))
a=[m for n,m,_,r in plain if n==13 and not r and m not in covered]
b=[m for n,m,_,r in plain if n==14 and not r]
assert len(a)==28 and len(b)==8
assert covered.issubset({m for n,m,_,r in plain if n==13 and not r})
P('Direct.lean').write_text('''import Exclude
import Unique
/-! Replay the residual examples without any permutation suggestions. -/
namespace DirectJoint
open PrefixTree BaseCut
def unpack (m : Nat) : Edges 14 :=
  Finset.univ.filter fun e => e.1.val < 11 ∧ e.2 < e.1 ∧
    m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true
def check13 (m : Nat) := Descent.run 0 8
  (OpenSetBound.screen 0 36 54 8 (fun _ _ => [])) (fun _ => false) 2 11 (Joint.unpack m)
def check14 (m : Nat) := Descent.run 0 7
  (OpenSetBound.screen 0 36 56 7 (fun _ _ => [])) (fun _ => false) 3 11 (unpack m)
end DirectJoint
''')
names=[]
for n,xs in [(13,a),(14,b)]:
 for j in range(0,len(xs),4):
  m=f'WalkJoint{n}p{j//4}'
  names.append(m)
  P(m+'.lean').write_text(f'''import Direct
/-! Direct evaluation on four masks. -/
namespace DirectJoint
set_option maxHeartbeats 32000000
set_option maxRecDepth 32000
def {m} : List Nat := {xs[j:j+4]}
theorem {m}_ok : {m}.all check{n} = true := by decide +kernel
end DirectJoint
''')
P('walks.txt').write_text('\n'.join(names)+'\n')
P('WalkRest.lean').write_text('import Extra\n'+''.join('import '+m+'\n' for m in names)+'''
/-! The two remaining lists are checked by evaluating the walks. -/
namespace DirectJoint
open PrefixTree BaseCut
set_option maxRecDepth 32000
set_option maxHeartbeats 8000000
''' + ''.join(f'''
def extra{n} := {" ++ ".join(ms)}
theorem reject{n} :
    ∀ P ∈ extra{n}.map {dec}, ¬ ∃ H : Matrix {n}, RangeTree.Peak H {a0} 36 {hi} ∧ PrefixTree.slice H 11 = P := by
  have all : extra{n}.all check{n} = true := by
    simp only [extra{n},List.all_append,{",".join(m+"_ok" for m in ms)},Bool.and_self]
  intro P hp
  obtain ⟨m,mem,rfl⟩ := List.mem_map.mp hp
  exact Descent.excluded 0 rfl 11 (by decide) (fun _ _ => []) _ (List.all_eq_true.mp all m mem)
''' for n,ms,dec,a0,hi in [(13,names[:7],'Joint.unpack',8,54),(14,names[7:],'unpack',7,56)])+'end DirectJoint\n')
