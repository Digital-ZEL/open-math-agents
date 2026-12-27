import TileDefs
import Families

namespace NumberCube.Geometry
open OddLabels

private theorem read_entry {α : Type} [Inhabited α] {xs : List α} {j : ℕ}
    (hj : j < xs.length) : xs.getD j default = xs[j] := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj]
  rfl

/-- A cyclic spectrum is read by a vertex index, with wraparound for the last edge. -/
private theorem spectrum_entry {α : Type} [Add α] [Inhabited α]
    (xs : List α) (k : α) (hk : k ∈ spectrum xs) :
    ∃ j < xs.length, xs.getD j default = k ∨
      xs.getD j default + xs.getD ((j+1)%xs.length) default = k := by
  rcases List.mem_append.mp hk with hv | he
  · obtain ⟨j,hj,h⟩ := List.mem_iff_getElem.mp hv
    exact ⟨j,hj,Or.inl ((read_entry hj).trans h)⟩
  obtain ⟨j,hj,h⟩ := List.mem_iff_getElem.mp he
  have hj' : j < xs.length := by
    rw [List.length_zipWith] at hj
    omega
  refine ⟨j,hj',Or.inr ?_⟩
  rw [List.getElem_zipWith] at h
  rw [read_entry hj']
  by_cases hmid : j+1 < xs.length
  · have hm : j < (xs.drop 1).length := by rw [List.length_drop]; omega
    rw [List.getElem_append_left hm, List.getElem_drop] at h
    rw [Nat.mod_eq_of_lt hmid, read_entry hmid]
    simpa only [Nat.add_comm 1 j] using h
  · have hend : j+1 = xs.length := by omega
    have hn : (xs.drop 1).length ≤ j := by rw [List.length_drop]; omega
    have hz : j - (xs.drop 1).length = 0 := by rw [List.length_drop]; omega
    have hpos : 0 < xs.length := by omega
    rw [List.getElem_append_right hn, List.getElem_take] at h
    rw [hend, Nat.mod_self, read_entry hpos]
    simpa only [hz] using h

theorem hex_weights (b Q : ℕ) :
    ∃ w : ℕ → ℕ, ∀ t < Q, ∀ k ∈ spectrum (hex (family b) Q t),
      ∃ j < 6, w (6*t+j) = k ∨ w (6*t+j) + w (6*t+(j+1)%6) = k := by
  let w := fun i : ℕ => (hex (family b) Q (i/6)).getD (i%6) default
  refine ⟨w, ?_⟩
  intro t _ k hk
  obtain ⟨j,hj,h⟩ := spectrum_entry _ k hk
  have hlen : (hex (family b) Q t).length = 6 := rfl
  rw [hlen] at hj h
  have read (m : ℕ) (hm : m < 6) : w (6*t+m) = (hex (family b) Q t).getD m default := by
    dsimp only [w]
    rw [show (6*t+m)/6 = t by omega, show (6*t+m)%6 = m by omega]
  refine ⟨j,hj,?_⟩
  rw [read j hj, read ((j+1)%6) (by omega)]
  exact h

/-- Lay out the two long cycles first, then one consecutive block per square.
Every row is read from its own block, even for the closing edge. -/
private theorem seed_layout (b : ℕ) (rows : List (List Form))
    (hs : rows.map List.length = [22,15] ++ List.replicate (3*b) 4) :
    ∃ u : ℕ → Form, ∀ xs ∈ rows, ∃ a : ℕ, ∀ j < xs.length,
      a+j < 37+12*b ∧ u (a+j) = xs.getD j default ∧
      cycleStep b (a+j) = a+(j+1)%xs.length := by
  rcases rows with _ | ⟨x, _ | ⟨y,zs⟩⟩
  · simp at hs
  · simp at hs
  simp only [List.map_cons, List.cons_append, List.nil_append, List.cons.injEq] at hs
  obtain ⟨hx,hy,hzs⟩ := hs
  let u := fun i : ℕ =>
    if i < 22 then x.getD i default
    else if i < 37 then y.getD (i-22) default
    else (zs.getD ((i-37)/4) default).getD ((i-37)%4) default
  refine ⟨u, ?_⟩
  intro xs hxs
  simp only [List.mem_cons] at hxs
  rcases hxs with rfl | rfl | hm
  · refine ⟨0, ?_⟩
    intro j hj
    rw [hx] at hj ⊢
    exact ⟨by omega, by simp only [u, Nat.zero_add, if_pos hj],
      by simp only [cycleStep, Nat.zero_add, if_pos hj]⟩
  · refine ⟨22, ?_⟩
    intro j hj
    rw [hy] at hj ⊢
    have h1 : ¬ 22+j < 22 := by omega
    have h2 : 22+j < 37 := by omega
    have h3 : 22+j-22 = j := by omega
    exact ⟨by omega, by simp only [u, if_neg h1, if_pos h2, h3],
      by simp only [cycleStep, if_neg h1, if_pos h2, h3]⟩
  · have hl : xs.length ∈ zs.map List.length := List.mem_map.mpr ⟨xs,hm,rfl⟩
    rw [hzs, List.mem_replicate] at hl
    have hz : zs.length = 3*b := by
      simpa only [List.length_map,List.length_replicate] using congrArg List.length hzs
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hm
    refine ⟨37+4*i, ?_⟩
    intro j hj
    rw [hl.2] at hj ⊢
    have h1 : ¬ 37+4*i+j < 22 := by omega
    have h2 : ¬ 37+4*i+j < 37 := by omega
    have h3 : 37+4*i+j < 37+12*b := by omega
    have h4 : (37+4*i+j-37)/4 = i := by omega
    refine ⟨h3,?_,?_⟩
    · dsimp only [u]
      rw [if_neg h1,if_neg h2,h4,show (37+4*i+j-37)%4 = j by omega,read_entry hi,he]
    · unfold cycleStep
      rw [if_neg h1,if_neg h2,if_pos h3,h4]
      omega

private theorem eval_add (Q : ℕ) (x y : Form) : eval Q (x+y) = eval Q x + eval Q y := by
  simp only [eval,Prod.fst_add,Prod.snd_add,Nat.add_mul]
  omega

theorem seed_weights (b Q : ℕ) (hb : b ≤ 9) :
    ∃ w : ℕ → ℕ, ∀ k, (∃ v ∈ seed (family b), eval Q v = k) →
      ∃ i < 37+12*b, w i = k ∨ w i + w (cycleStep b i) = k := by
  obtain ⟨u,hu⟩ := seed_layout b (family b).rows (family_fits b hb).2.1.1
  refine ⟨fun i => eval Q (u i), ?_⟩
  rintro k ⟨v,hv,rfl⟩
  obtain ⟨xs,hxs,hm⟩ := List.mem_flatMap.mp hv
  obtain ⟨a,ha⟩ := hu xs hxs
  obtain ⟨j,hj,h⟩ := spectrum_entry xs v hm
  obtain ⟨hi,hw,hs⟩ := ha j hj
  refine ⟨a+j,hi,?_⟩
  dsimp only
  rw [hw,hs,(ha ((j+1)%xs.length) (Nat.mod_lt _ (by omega))).2.1]
  rcases h with hv | he
  · exact Or.inl (congrArg (eval Q) hv)
  · exact Or.inr ((eval_add Q _ _).symm.trans (congrArg (eval Q) he))

end NumberCube.Geometry
