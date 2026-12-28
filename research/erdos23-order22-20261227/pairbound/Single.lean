import PairCapacity
/-! Joint capacity on a packed eleven-vertex prefix. -/
namespace Joint
open PrefixTree BaseCut OpenSetBound Fork
set_option maxHeartbeats 4000000
set_option maxRecDepth 32000
def unpack (m : Nat) : Edges 13 :=
  Finset.univ.filter fun e => e.1.val < 11 ∧ e.2 < e.1 ∧
    m.testBit (e.1.val*(e.1.val-1)/2+e.2.val) = true

def fails (m : Nat) : Bool :=
  let E := unpack m
  let d := Strong.bound 0 8 11 E
  let t := (late 13 11).card
  let v := volume E
  decide (v + 2*(t*alpha E 11 d) < 36 ∧ 2*v + 4*reduced E 11 d + t^2 < 72)

theorem exclude (m : Nat) (bad : fails m = true) :
    ¬ ∃ H : Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = unpack m := by
  rintro ⟨H,h,eq⟩
  have c := capacity h 11 _ (Strong.le_bound h 0 rfl 11)
  rw [eq] at c
  unfold fails at bad
  have b := of_decide_eq_true bad
  exact c.elim (Nat.not_le_of_lt b.1) (Nat.not_le_of_lt b.2)
end Joint
