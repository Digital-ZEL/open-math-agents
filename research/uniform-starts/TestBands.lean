import BoundaryCases
namespace NumberCube.Tests
example : IsLeast (fixedSupport 3 0) 14 := three_minimum _
example : IsLeast (fixedSupport 3 (-26)) 14 := three_minimum _
example : IsLeast (fixedSupport 3 (-27)) 15 := three_minimum _
example : IsLeast (fixedSupport 3 1) 15 := three_minimum _
example : IsLeast (fixedSupport 4 13) 25 := (four_table _).2 (by decide) (by decide)
example : IsLeast (fixedSupport 4 (-72)) 25 := (four_table _).2 (by decide) (by decide)
example : IsLeast (fixedSupport 4 38) 26 := (four_table _).2 (by decide) (by decide)
example : IsLeast (fixedSupport 4 (-87)) 27 := four_far _ (by decide)
example : IsLeast (fixedSupport 5 0) 37 := five_small _ (by decide) (by decide)
example : IsLeast (fixedSupport 5 25) 38 := five_small _ (by decide) (by decide)
example : IsLeast (fixedSupport 5 39) 39 := (five_table _).2 (by decide) (by decide)
example : IsLeast (fixedSupport 5 52) 40 := (five_table _).2 (by decide) (by decide)
example : IsLeast (fixedSupport 5 66) 41 := (five_table _).2 (by decide) (by decide)
example : IsLeast (fixedSupport 5 67) 42 := five_far _ (by decide)
example : Gap 4 26 26 := (four_table _).1
example : Gap 4 39 27 := (four_table _).1
example : Gap 5 26 39 := (five_table _).1
example : Gap 5 53 41 := (five_table _).1
example : IsLeast (fixedSupport 6 96) 60 := tail_minimum 6 (by decide) 96 (by decide)
example : IsLeast (fixedSupport 7 139) 82 := tail_minimum 7 (by decide) 139 (by decide)
example : IsLeast (fixedSupport 10 292) 167 := tail_minimum 10 (by decide) 292 (by decide)
example : IsLeast (fixedSupport 14 (-1167)) 327 := tail_minimum 14 (by decide) _ (by decide)
example : ¬(166 ∈ fixedSupport 10 292) := by
  intro h
  exact (by decide : ¬167 ≤ 166) ((tail_minimum 10 (by decide) 292 (by decide)).2 h)
end NumberCube.Tests
