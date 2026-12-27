import FarStarts

namespace NumberCube

/-- At side 3m one cannot save k+1 cells if the reflected start is
strictly above N - (27(k+1)-1)/2. The construction is separate. -/
theorem savings_lower {m k s : ℕ} {a : ℤ} (hs : s ∈ fixedSupport (3*m) a)
    (hsize : 9*((k:ℤ)+1) ≤ 3*((3*m:ℕ):ℤ)^2)
    (ha : 0 < endStart (3*m) a)
    (hgap : 6*((3*m:ℕ):ℤ)^2 + 1 < 2*endStart (3*m) a + 27*((k:ℤ)+1)) :
    15*m^2 ≤ s+k := by
  have h := deficit_lower hs ha (by omega : 1 ≤ 9*((k:ℤ)+1)) hsize (by omega)
  push_cast at h
  have hb : 15*(m:ℤ)^2 ≤ (s:ℤ)+k := by
    have h' : 15*(m:ℤ)^2 < 1+(s:ℤ)+k := by linarith only [h]
    omega
  exact_mod_cast hb

end NumberCube
