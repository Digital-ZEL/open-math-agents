"""Generate a binarily searched separator and cumulative prefix proof."""
from pathlib import Path
import sys,json
if not __debug__:raise RuntimeError
name=sys.argv[1]
cases=json.loads(Path('cases.json').read_text())
a=json.loads(Path('audit.json').read_text())
n=a['order']
old=sys.argv[2]
xs=sorted(m for m,_,_ in cases)
assert len(xs)==len(set(xs))==a['added']
def tree(xs):
 if len(xs)==1:return f'decide (x = {xs[0]})'
 i=len(xs)//2
 return f'(if x < {xs[i]} then {tree(xs[:i])} else {tree(xs[i:])})'
decode='Joint' if n==13 else 'DirectJoint'
field='excluded' if n==13 else 'large'
cap='8 36 54' if n==13 else '7 36 56'
size=(87142-64 if n==13 else 94641)-a['remaining']
s=f"""import {name}Masks
import {old}
/-! Check both sides of the generated separator. No correctness assumption
about its construction or the external census is needed. -/
namespace {name}Union
set_option maxHeartbeats 300000000
set_option maxRecDepth 120000
def masks := {old}.masks ++ {name}Masks.masks
def {field} := masks.map {decode}.unpack
def pick (x : Nat) : Bool := {tree(xs)}

theorem unique : masks.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨List.Nodup.of_map {decode}.unpack {old}.exclusions.2.2.1, by decide +kernel,?_⟩
  have before : {old}.masks.all (fun m => !(pick m)) = true := by decide +kernel
  have after : {name}Masks.masks.all pick = true := by decide +kernel
  intro x hx y hy h
  subst y
  have no := List.all_eq_true.mp before x hx
  simp [List.all_eq_true.mp after x hy] at no

theorem exclusions :
    {name}Masks.masks.length = {len(xs)} ∧ {field}.length = {size} ∧ {field}.Nodup ∧
    (∀ P ∈ {field}, ¬ ∃ H : BaseCut.Matrix {n}, RangeTree.Peak H {cap} ∧ PrefixTree.slice H 11 = P) := by
  refine ⟨by decide +kernel, by rw [{field},List.length_map]; decide +kernel,?_,?_⟩
  · have b : masks.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    apply List.Nodup.map_on _ unique
    intro x hx y hy
    exact {decode}.inject (of_decide_eq_true (List.all_eq_true.mp b x hx))
      (of_decide_eq_true (List.all_eq_true.mp b y hy))
  · intro P mem
    obtain ⟨v,h,rfl⟩ := List.mem_map.mp mem
    rcases List.mem_append.mp h with old|fresh
    · exact {old}.exclusions.2.2.2 _ (List.mem_map.mpr ⟨v,old,rfl⟩)
    · exact {name}Masks.reject v fresh
end {name}Union
"""
Path(name+'Union.lean').write_text(s)
if n==13:
 s=s[:s.index('  · have b')]+'  · exact Joint.distinct unique (by decide +kernel)\n'+s[s.index('  · intro P mem'):]
 Path(name+'Union.lean').write_text(s)
