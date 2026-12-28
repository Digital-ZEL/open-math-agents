"""Turn the integer arrays into Lean kernel certificates for each finite interval."""
from pathlib import Path
import json,sys
from itertools import product
root=Path(__file__).resolve().parent
def core(n,bias,bits,ibits):
 N=3*n*n
 return f"""import DenseNine

namespace NumberCube.Span{n}
open Finset
set_option maxHeartbeats 6000000

def decode (t : ℕ) : Free.Array3 ℤ {n} :=
  fun x y z => (Sparse.field {bits} t ({n*n}*x.val+{n}*y.val+z.val) : ℤ) - {bias}

def pick (p : ℕ) (k : Fin {N}) : Line {n} :=
  let q := Sparse.field {ibits} p k.val
  (Sparse.wrap 3 (q/{n*n}), Sparse.wrap {n} (q/{n}), Sparse.wrap {n} q)

theorem certificate (a : ℤ) (s t p : ℕ)
    (h : (∀ k : Fin {N}, Free.line (decode t) (pick p k) = a + k.val) ∧
         Free.support (decode t) = s) : s ∈ fixedSupport {n} a := by
  have hc : (Icc a (a+{N-1})).card = (univ : Finset (Line {n})).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    omega
  have hr : univ.image (Free.line (decode t)) = Icc a (a+{N-1}) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq hc.symm)
    intro x hx
    rw [mem_Icc] at hx
    let k : Fin {N} := ⟨(x-a).toNat, by omega⟩
    exact mem_image.mpr ⟨pick p k,mem_univ _,(h.1 k).trans (by dsimp [k]; omega)⟩
  refine ⟨decode t,?_,hr.trans (congrArg (fun z : ℤ => Icc a z)
    (show a+{N-1} = a+3*({n}:ℤ)^2-1 by ring)),h.2⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, hr]
  exact hc

"""
def packet(n,a,row,bias,bits,ibits):
 N=3*n*n
 tbl=dict(row)
 assert len(tbl)==len(row) and all(0<=i<n**3 and v for i,v in row)
 def cell(x,y,z):return tbl.get((n*x+y)*n+z,0)
 inverse={}
 for d,i,j in product(range(3),range(n),range(n)):
    s=sum(cell(*((i,j)[:d]+(x,)+(i,j)[d:])) for x in range(n))
    inverse[s]=d*n*n+n*i+j
 assert set(inverse)==set(range(a,a+N)) and max(inverse.values())<2**ibits
 values=[bias+tbl.get(i,0) for i in range(n**3)]
 assert 0<=min(values)<=max(values)<2**bits
 t=sum(v<<(bits*i) for i,v in enumerate(values))
 p=sum(inverse[a+i]<<(ibits*i) for i in range(N))
 return f'  · exact certificate ({a}) {len(tbl)}\n      {hex(t)}\n      {hex(p)}\n      (by decide +kernel)\n'
def generate(n):
 N=3*n*n
 bias=124 if n==9 else (96 if n>6 else 64)
 bits,ibits=(9,8) if n>6 else (8,7)
 text=core(n,bias,bits,ibits)
 rows=dict(json.loads((root/f'side{n}.json').read_text()))
 lo=min(rows)
 end=max(rows)
 assert sorted(rows)==list(range(lo,end+1))
 intervals=[]
 while lo<=end:
    hi=lo
    s=len(rows[lo])
    while hi<min(lo+13,end) and len(rows[hi+1])==s:hi+=1
    name='part'+str(len(intervals))
    text+=f'''set_option maxHeartbeats 160000000 in
theorem {name} (a : ℤ) (h₁ : ({lo}:ℤ) ≤ a) (h₂ : a ≤ {hi}) :
    {s} ∈ fixedSupport {n} a := by
  interval_cases a
'''
    for a in range(lo,hi+1):text+=packet(n,a,rows[a],bias,bits,ibits)
    text+='\n'
    intervals.append((lo,hi,s,name))
    lo=hi+1
 head,_,tail=(root/f'Tail{n}.txt').read_text().partition('/--')
 text+=head
 for i,(lo,hi,s,name) in enumerate(intervals):
    if i+1<len(intervals):
        text+=f'  by_cases h{i} : endStart {n} a ≤ {hi}\n  · '
    else:text+='  '
    tactic="split_ifs <;> omega" if n%2 else "omega"
    text+=f'exact ⟨{s},{name} (endStart {n} a) (by omega) (by omega),by {tactic}⟩\n'
 text+='\n/--'+tail
 text+=f'\nend NumberCube.Span{n}\n'
 return text
if __name__=='__main__':print(generate(int(sys.argv[1])),end='')
