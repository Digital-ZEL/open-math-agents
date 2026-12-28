import TailBound
/-! Evaluate one level parent by parent. Multiplicity does not affect coverage. -/
namespace Layer9
open PrefixTree Finset
variable {n : ℕ}

def children (a k : ℕ) (sc : ℕ → Edges n → Bool) (code : Edges n → ℕ) : Multiset ℕ :=
  ∑ P ∈ enumerate a sc k, ((grow P k a).filter (fun F => sc (k+1) F)).val.map code

theorem exactImage (a k : ℕ) (sc : ℕ → Edges n → Bool) (code : Edges n → ℕ)
    (m : ℕ) : m ∈ children a k sc code ↔
      ∃ F ∈ enumerate a sc (k+1), code F = m := by
  classical
  rw [children,enumerate]
  simp only [Multiset.mem_sum,Multiset.mem_map,Finset.mem_val,mem_filter,mem_biUnion]
  constructor
  · rintro ⟨P,hP,F,⟨hf,ok⟩,eq⟩
    exact ⟨F,⟨⟨P,hP,hf⟩,ok⟩,eq⟩
  · rintro ⟨F,⟨⟨P,hP,hf⟩,ok⟩,eq⟩
    exact ⟨P,hP,F,⟨hf,ok⟩,eq⟩
end Layer9
