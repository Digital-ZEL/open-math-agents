import Std
namespace Five
theorem cut (f b : Nat) (hf : f ≤ 8)
    (weighted : 3*(28-f) + 2*(8-f) + 2*b ≤ 64) :
    f = 8 ∧ b ≤ 2 := by omega

theorem noThird (a b c : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) (hc : 3 ≤ c)
    (total : a+b+c ≤ 8) : False := by omega

theorem middle (b eFull eMiddle outside : Nat)
    (allEdges : eFull + 64 + b = 122 + 2*b)
    (split : eFull = eMiddle + outside) (cap : outside ≤ 4+5*6) :
    24 + b ≤ eMiddle := by omega

theorem bipartiteCount (c m : Nat) (odd : c = 5 ∨ c = 7 ∨ c = 9)
    (upper : m ≤ c + (10-c)*(c/2) + (10-c)^2/4) (lower : m ≥ 24) : False := by
  rcases odd with rfl | rfl | rfl <;> simp at upper <;> omega

theorem half (b extra cost : Nat)
    (budget : extra + 2 + 2*b ≤ 4)
    (fees : cost ≤ 2*5 + extra) : cost + 2*b ≤ 12 := by omega

theorem remaining (b triples quads : Nat) (order : triples + quads = 20)
    (incidences : 3*triples + 4*quads + 2*b = 64) :
    quads + 2*b = 4 ∧ (quads = 0 ∨ quads = 2 ∨ quads = 4) := by omega
#print axioms cut
#print axioms noThird
#print axioms middle
#print axioms bipartiteCount
#print axioms half
#print axioms remaining
end Five
