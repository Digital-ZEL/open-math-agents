"""Generate the explicit Lean witnesses. No result depends on trusting this generator."""
from labels import template
from pathlib import Path
HEADER="""import Mathlib.Data.Int.Basic

namespace NumberCube.Cycles

def links : List ℤ → List ℤ
  | [] => []
  | a :: rest => List.zipWith (· + ·) (a :: rest) (rest ++ [a])

def covers (fixed : List (List ℤ)) (moving : ℤ → List (List ℤ))
    (m x : ℤ) (f : List ℤ → List ℤ) : Prop :=
  x ∈ fixed.flatMap f ∨ ∃ t : ℤ, 0 ≤ t ∧ t < m-1 ∧ x ∈ (moving t).flatMap f

def complete (F : ℤ → List (List ℤ)) (V : ℤ → ℤ → List (List ℤ)) (m c : ℤ) : Prop :=
  (∀ x : ℤ, 0 ≤ x → x < c → covers (F m) (V m) m x id) ∧
  (∀ x : ℤ, (c-1)/2 ≤ x → x < 3*c/2 → (c%2 = 1 ∨ x ≠ c-1) →
    covers (F m) (V m) m x links)

set_option maxHeartbeats 12000000
set_option maxRecDepth 8000
"""
def expr(a,b=0,t=0):
    terms=[]
    for coef,var in [(a,'m'),(b,''),(t,'t')]:
        if not coef:continue
        sign=(' - ' if terms else '-') if coef<0 else (' + ' if terms else '')
        value=var if abs(coef)==1 and var else str(abs(coef))+('*'+var if var else '')
        terms.append(sign+value)
    return ''.join(terms) or '0'
def text(rows):return '[\n    '+',\n    '.join('['+', '.join(expr(*a) for a in r)+']' for r in rows)+']'
def flatten(rows,edge):
    return [tuple(a+b for a,b in zip(x,y)) if edge else x for r in rows for x,y in zip(r,r[1:]+r[:1])]
def render(name):
    F,V=template(name)
    c=expr(18,sum(map(len,F))-18)
    out=[f'def {name}F (m : ℤ) : List (List ℤ) := '+text(F),
         f'def {name}V (m t : ℤ) : List (List ℤ) := '+text(V),
         f'theorem {name}_cover (m : ℤ) (hm : 1 ≤ m) : complete {name}F {name}V m ({c}) := by\n  constructor']
    for edge in (False,True):
        fixed=flatten(F,edge)
        moving=flatten(V,edge)
        out.append(('  · intro x hl hu hg' if edge else '  · intro x hl hu')+'\n    by_contra h')
        out.append(f'    have hF : x ∉ ({name}F m).flatMap '+('links' if edge else 'id')+' := fun hx => h (.inl hx)')
        out.append(f'    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ ({name}V m t).flatMap '+('links' if edge else 'id')+' :=\n      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)')
        out.append(f'    simp only [{name}F, {name}V, List.flatMap_cons, List.flatMap_nil,\n      '+('links, List.zipWith, List.cons_append, List.nil_append' if edge else 'List.mem_append, id_eq')+', List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV')
        # Order the fixed points and interlaced progressions by their first value.
        def get(i,rows):
            if edge:return '.2'*i+('.1' if i<sum(map(len,rows))-1 else '')
            acc=''
            for r,row in enumerate(rows):
                if i<len(row):
                    if r<len(rows)-1:acc+='.1'
                    return acc+'.2'*i+('.1' if i<len(row)-1 else '')
                i-=len(row)
                acc+='.2'
        data=[((a,b),(a,b),0,i) for i,(a,b,d) in enumerate(fixed)]
        for i,(a,b,d) in enumerate(moving):
            start,end=(a,b),(a+d,b-2*d)
            if d<0:start,end=end,start
            data.append((start,end,abs(d),i))
        data.sort()
        steps=[]
        while data:
            L,R,d,i=data.pop(0)
            ids=[i]
            if d==2:
                L2,R2,d2,j=data.pop(0)
                assert L2==(L[0],L[1]+1) and R2==(R[0],R[1]+1) and d2==2
                R=R2
                ids.append(j)
            steps.append((L,R,d,ids))
        for j,(L,R,d,ids) in enumerate(steps):
            out.append(f'    have p{j} : {expr(*R)} < x := by')
            if d==0:
                out.append('      have hne := hF'+get(ids[0],F))
                out.append('      clear hF hV; omega')
            else:
                out.append('      clear hF')
                out.append(f'      have lower : {expr(*L)} ≤ x := by omega')
                out.append('      by_contra bad')
                if d==2:out.append(f'      by_cases par : (x - ({expr(*L)})) % 2 = 0')
                for i in ids:
                    a,b,v=moving[i]
                    residual=('x - ('+expr(a,b)+')') if v>0 else ('('+expr(a,b)+') - x')
                    t='('+residual+')'+(' / 2' if abs(v)==2 else '')
                    out.append(('      · ' if d==2 else '      ')+f'have Z := hV ({t}) (by omega) (by omega)')
                    out.append(('        ' if d==2 else '      ')+'exact Z'+get(i,V)+' (by omega)')
            if j>0:out.append(f'    clear p{j-1}')
        out.append('    clear hF hV; omega')
    return '\n'.join(out)
if __name__=='__main__':
 import sys
 ns=sys.argv[1:] or ['even9','odd9','even6','odd6']
 print(HEADER)
 for n in ns:print(render(n))
 if len(ns)==4:
    print("""
theorem joint (m : ℤ) (hm : 1 ≤ m) :
    complete even9F even9V m (18*m) ∧ complete odd9F odd9V m (18*m-9) ∧
    complete even6F even6V m (18*m-3) ∧ complete odd6F odd6V m (18*m+6) :=
  ⟨even9_cover m hm, odd9_cover m hm, even6_cover m hm, odd6_cover m hm⟩
""")
 print('end NumberCube.Cycles')
