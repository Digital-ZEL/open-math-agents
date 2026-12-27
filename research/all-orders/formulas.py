"""Generate the Lean witnesses from the same parameters used to build each cube."""
from pathlib import Path
from odd import T

def lean():
    out="""import Interval

namespace NumberCube.OddLabels
def family : ℕ → Pattern
"""
    for j,d in enumerate(T['labels']):
        p=', '.join(map(str,d['params']))
        rows=',\n      '.join('['+','.join(f'({u},{v})' for u,v in row)+']' for row in d['cycles'])
        out+=f'  | {j} => ⟨{p},\n    [{rows}]⟩\n'
    out+="""
  | _ => ⟨0,0,0,0,0,[]⟩

set_option maxHeartbeats 4000000 in
theorem family_fits (j : ℕ) (hj : j ≤ 9) : Fits (family j) j := by
  interval_cases j <;> decide +kernel

/-- Every target positive line sum occurs as a vertex or edge value.
The seed has a 22-cycle, a 15-cycle and 3j four-cycles. -/
theorem all_labels (j Q : ℕ) (hj : j ≤ 9) :
    ((family j).rows.map List.length = [22,15] ++ List.replicate (3*j) 4) ∧
    ∀ k, 1 ≤ k → k ≤ 12*Q+74+24*j → Attained (family j) Q k :=
  ⟨(family_fits j hj).2.1.1, fun k => fill _ j (family_fits j hj) Q k⟩

end NumberCube.OddLabels
"""
    return out

if __name__=='__main__':Path('Families.lean').write_text(lean())
