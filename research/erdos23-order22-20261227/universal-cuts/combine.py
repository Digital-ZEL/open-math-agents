from pathlib import Path as P
for n in (13,14):
 names=sorted(p.stem for p in P('.').glob(f'Uni{n}B*.lean'))
 a=[f'import {k}' for k in names]+[f'import Just{n}',f'namespace Core{n}.Universal','open Finset','set_option maxRecDepth 120000','set_option maxHeartbeats 500000000']
 def combine(ns,k):
    if len(ns)==1:return ns[0]
    i=len(ns)//2
    x=combine(ns[:i],k+'L');y=combine(ns[i:],k+'R')
    a.append(f'def {k} := {x} ++ {y}')
    a.append(f'theorem {k}_ok : {k}.all Quick{n}.good = true := by\n  rw [{k}, List.all_append, {x}_ok, {y}_ok]; rfl')
    return k
 t=combine(names,'table')
 a.append(f'''theorem count : {t}.length = {82 if n==13 else 19569} := by decide +kernel
theorem verified {{α : Type}} (N : Finset α) (sz : N.card = {21-n}) (r : Row) (listed : r ∈ {t})
    (m : α → ℕ) (bound : ∀ i ∈ N, m i < {1<<n})
    (ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false) :
    ∃ s : ℕ, base r.g s + 2 * ∑ i ∈ N, fee (m i) s < 36 :=
  average N sz r (Quick{n}.justify r (List.all_eq_true.mp {t}_ok r listed)) m bound ind
end Core{n}.Universal''')
 P(f'AllUni{n}.lean').write_text('\n'.join(a)+'\n')
