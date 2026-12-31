import Std
namespace SiteDensity

def wrap (c x : Nat) := if x < c then x else x - c

def arc (c i j d : Nat) : Prop :=
  0 < d ∧ d < c ∧ (i + d = j ∨ i + d = j + c)

theorem certificate (m c : Nat) (s : List Nat) (b : Nat → Nat)
    (size : 2*m ≤ c) (unique : s.Nodup)
    (bounds : ∀ i ∈ s, i < c ∧ 1 ≤ b i ∧ 2*b i ≤ m)
    (avoid : ∀ i ∈ s, ∀ j ∈ s, ∀ d, arc c i j d →
      b i ≠ d + b j ∧ b j ≠ d + b i ∧ b i + d + b j ≠ 2*m) :
    2*s.length ≤ c := by
  let X := fun i => wrap c (i + b i)
  let Y := fun i => wrap c (i + 2*m - b i)
  have inj : ∀ f : Nat → Nat, (f = X ∨ f = Y) → (s.map f).Nodup := by
    intro f hf
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ unique
    intro i j hi hj ne eq
    have bi := bounds i hi
    have bj := bounds j hj
    have h1 : b i = b j ∨ ¬arc c i j (b i - b j) := by
      right
      intro h
      have := (avoid i hi j hj _ h).1
      unfold arc at h
      omega
    have h2 : ¬arc c j i (b j - b i) := by
      intro h
      have := (avoid j hj i hi _ h).1
      unfold arc at h
      omega
    have h3 : ¬arc c i j (b j - b i) := by
      intro h
      have := (avoid i hi j hj _ h).2.1
      unfold arc at h
      omega
    have h4 : ¬arc c j i (b i - b j) := by
      intro h
      have := (avoid j hj i hi _ h).2.1
      unfold arc at h
      omega
    unfold arc at h1 h2 h3 h4
    rcases hf with rfl | rfl <;> simp only [X,Y,wrap] at eq <;> split at eq <;> split at eq <;> omega
  have distinct : (s.map X ++ s.map Y).Nodup := by
    refine List.nodup_append.mpr ⟨inj X (.inl rfl), inj Y (.inr rfl), ?_⟩
    intro x hx y hy eq
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hy
    have bi := bounds i hi
    have bj := bounds j hj
    have h : arc c j i (2*m - b i - b j) := by
      unfold arc
      simp only [X,Y,wrap] at eq
      split at eq <;> split at eq <;> omega
    have := (avoid j hj i hi _ h).2.2
    omega
  have sub : s.map X ++ s.map Y ⊆ List.range c := by
    intro x hx
    apply List.mem_range.mpr
    rcases List.mem_append.mp hx with hx | hx <;>
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx <;>
      have := bounds i hi <;> simp only [X,Y,wrap] <;> split <;> omega
  have := distinct.length_le_of_subset sub
  simp only [List.length_append,List.length_map,List.length_range] at this
  omega
end SiteDensity
