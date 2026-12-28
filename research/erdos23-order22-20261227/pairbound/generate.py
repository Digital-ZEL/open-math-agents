from pathlib import Path
xs=list(map(int,Path('masks.txt').read_text().split()))
assert len(xs)==1433 and xs==sorted(set(xs))
names=[]
for i in range(0,len(xs),32):
 name=f'PartJoint{i//32:02}'
 names.append(name)
 Path(name+'.lean').write_text(f'''import Single
/-! A batch of prefix obstructions. -/
namespace Joint
set_option maxHeartbeats 8000000
set_option maxRecDepth 32000
def {name} : List Nat := {xs[i:i+32]}
theorem {name}_ok : {name}.all fails = true := by decide +kernel
end Joint
''')
Path('parts.txt').write_text('\n'.join(names)+'\n')
def join(names):
 if len(names)==1:return names[0]
 i=len(names)//2
 return '('+join(names[:i])+' ++ '+join(names[i:])+')'
def aggregate(names,file):
 Path(file+'.lean').write_text('import Unique\n'+''.join('import '+m+'\n' for m in names)+'''
/-! Distinct decoded prefixes and exclusion of every completion in the band. -/
namespace Joint
open BaseCut PrefixTree
set_option maxRecDepth 32000
set_option maxHeartbeats 8000000
def masks := '''+join(names)+'''
theorem exclusions :
    masks.length = '''+str(min(len(names)*32,len(xs)))+''' ∧ (masks.map unpack).Nodup ∧
    ∀ P ∈ masks.map unpack, ¬ ∃ H : Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = P := by
  have all : masks.all fails = true := by
    simp only [masks,List.all_append,'''+','.join(m+'_ok' for m in names)+''',Bool.and_self]
  have asc : increasing 0 masks = true := by decide +kernel
  refine ⟨by decide +kernel, distinct (ordered asc).2 (by decide +kernel),?_⟩
  intro P hp
  obtain ⟨m,mem,rfl⟩ := List.mem_map.mp hp
  exact exclude m (List.all_eq_true.mp all m mem)
end Joint
''')
aggregate(names,'EmptyMasks')
