"""Emit a Lean certificate for a list of positive starting sums."""
from pathlib import Path
from itertools import product
import json
root = Path(__file__).resolve().parent

def packet(n,a,entries,s):
    pts={tuple(p):v for p,v in entries}
    coords=list(product(range(n),repeat=3))
    assert len(entries)==len(pts)==s and pts.keys()<=set(coords)
    bias=128 if n==4 else 0
    assert all(type(v)==int and -bias<=v<256-bias and v and (a<0 or v>=0) for v in pts.values())
    inv={}
    for d,x,y in product(range(3),range(n),range(n)):
        value=sum(v for p,v in pts.items() if p[:d]+p[d+1:]==(x,y))
        if value in inv:raise ValueError('Duplicate line sum')
        inv[value]=n*n*d+n*x+y
    assert set(inv)==set(range(a,a+3*n*n))
    vals=sum((bias+pts.get(p,0))<<(8*i) for i,p in enumerate(coords))
    perm=sum(inv[a+i]<<(i*(3*n*n-1).bit_length()) for i in range(3*n*n))
    return f'  · exact verified {a} {s}\n      {hex(vals)}\n      {hex(perm)}\n      (by decide +kernel)\n'

def generate(n, groups):
    name={4:'Four',5:'Five'}[n]
    tab=json.loads((root/(name.lower()+'.json')).read_text())
    out=f'''import {name}{"Middle" if n==4 else "Small"}

namespace NumberCube.{name}Outer
open {name}Table Finset

def Realized (a : ℤ) (s : ℕ) : Prop :=
  ∃ C : Free.Array3 ℤ {n}, Free.Distinct C ∧
    univ.image (Free.line C) = Icc a (a+{3*n*n-1}) ∧ Free.support C = s ∧
    ∀ i j k, 0 ≤ C i j k

lemma verified (a : ℤ) (s t p : ℕ)
    (h : (∀ k : Fin {3*n*n}, Free.line (decode t) (pick p k) = a + k.val) ∧
         Free.support (decode t) = s ∧ (∀ i j k, 0 ≤ decode t i j k)) :
    Realized a s := by
  have hc : (Icc a (a+{3*n*n-1})).card = (univ : Finset (Line {n})).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    omega
  have hr : univ.image (Free.line (decode t)) = Icc a (a+{3*n*n-1}) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq hc.symm)
    intro x hx
    rw [mem_Icc] at hx
    let k : Fin {3*n*n} := ⟨(x-a).toNat, by omega⟩
    exact mem_image.mpr ⟨pick p k,mem_univ _,(h.1 k).trans (by dsimp [k]; omega)⟩
  refine ⟨decode t,?_,hr,h.2⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, hr]
  exact hc

lemma attain {{a : ℤ}} {{s : ℕ}} (h : Realized a s) : s ∈ fixedSupport {n} a := by
  obtain ⟨C,hi,hr,hs,_⟩ := h
  exact ⟨C,hi,by rw [hr]; congr 1; norm_num; ring,hs⟩
'''
    if n==5:
        out=out.replace('decode t', 'positive t').replace('def Realized', """def positive (t : ℕ) : Free.Array3 ℤ 5 :=
  fun x y z => (Sparse.field 8 t (25*x.val+5*y.val+z.val) : ℤ)

def Realized""")
    for lo,hi,s in groups:
        out+=f'''
set_option maxHeartbeats 12000000 in
theorem band{s} (a : ℤ) (hl : {lo} ≤ a) (hu : a ≤ {hi}) : Realized a {s} := by
  interval_cases a
'''
        for a in range(lo,hi+1):out+=packet(n,a,tab[str(a)],s)
    return out+f'\nend NumberCube.{name}Outer\n'

if __name__=='__main__':
    import sys
    groups={4:[(13,25,25),(26,38,26),(39,39,27)],5:[(26,39,39),(40,52,40),(53,66,41)]}
    n=int(sys.argv[1])
    print(generate(n,groups[n]),end='')
