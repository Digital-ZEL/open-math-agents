import Std

/- Arithmetic only. The deletion identity, degree bounds, maximality and
   the finite enumerations are external hypotheses. -/
namespace ColumnCover

/-- The ten core vertices, both anchors and one more owner form a half. -/
theorem support (e p : Nat) (floor : 14 ≤ e+2+p) : 12 ≤ e+p := by
  omega

/-- A deletion loses L edges, and h of the s incidences disappear. -/
theorem deletion (m L s h kept : Nat) (rows : L+kept = m) (hits : h ≤ s) :
    14 ≤ kept+1+(s-h) ↔ L+h+13 ≤ m+s := by
  omega

/-- Comparing two full neighbors on the same residual. -/
theorem maximalOutside (m e other q q' : Nat) (marked : e+q = m)
    (alternative : other+q' = m) (choice : other ≤ e) : q ≤ q' := by
  omega

/-- If k other columns are compulsory, charge them once. -/
theorem forced (k slots paid extra : Nat) (owners : k+slots = 7)
    (cap : extra ≤ 7*slots) (total : 51 ≤ 7+paid+extra) :
    7*k ≤ paid+5 := by
  omega

#print axioms support
#print axioms deletion
#print axioms maximalOutside
#print axioms forced
end ColumnCover
