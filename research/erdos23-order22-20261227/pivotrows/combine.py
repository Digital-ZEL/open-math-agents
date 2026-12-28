from pathlib import Path as P

def fold(xs,f):
 if len(xs)==1:return xs[0]
 i=len(xs)//2
 return f(fold(xs[:i],f),fold(xs[i:],f))

def combine(names,ns,prefix,tail):
 files=[m.replace('MixProof','TightProof') if m.replace('MixProof','TightProof') in P('tight.txt').read_text().split() else m for m in names]
 s='import Certified\n'+''.join('import '+m+'\n' for m in files)+f'''/-! Combine disjoint batches of prefix obstructions. -/
namespace {ns}
open BaseCut PrefixTree {prefix}
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
'''
 for n,dec in [(13,'Joint.unpack'),(14,'DirectJoint.unpack')]:
  ms=[x for x in names if x.startswith(f'{prefix}{n}')]
  expr=fold(ms,lambda x,y:f'({x} ++ {y})')
  proof=fold([m+'_sound' for m in ms],lambda x,y:f'(List.forall_mem_append.mpr ⟨{x},{y}⟩)')
  s+=f'''
def new{n} := {expr}
theorem reject{n} : ∀ P ∈ new{n}.map {dec}, ¬ ∃ H : Matrix {n}, RangeTree.Peak H {21-n} 36 {28+2*n} ∧ PrefixTree.slice H 11 = P := by
  have checked : ∀ m ∈ new{n}, ¬ ∃ H : Matrix {n}, RangeTree.Peak H {21-n} 36 {28+2*n} ∧ PrefixTree.slice H 11 = {dec} m := by
    unfold new{n}
    exact {proof}
  intro P hp
  obtain ⟨m,h,rfl⟩ := List.mem_map.mp hp
  exact checked m h
'''
 P(ns+'.lean').write_text(s+tail)
combine(P('parts.txt').read_text().split(),'NewRows444','RowProof',P('union.txt').read_text().replace('end UnionRows','end NewRows444'))
combine(P('more.txt').read_text().split(),'MixedList','MixProof','end MixedList\n')
