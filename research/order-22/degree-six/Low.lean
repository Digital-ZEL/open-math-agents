import Mathlib
/-!
# A star-flip inequality for triangle-free graphs of maximum degree five

Choose a coloring of minimum monochromatic cost. The slack of a vertex
is its crossing degree minus its monochromatic degree. A vertex with
two monochromatic neighbors has slack at most one. For any center, flip
it and all its crossing neighbors of this kind. Those neighbors form
an independent set, so each one consumes at least one unit of the
center's slack. Summing over centers gives the order-22 result.
-/
namespace Low
open Finset SimpleGraph
open scoped Classical
variable {V : Type*}

noncomputable def mono (G : SimpleGraph V) (c : V → Bool) (i j : V) : ℕ :=
  if G.Adj i j ∧ c i = c j then 1 else 0
noncomputable def loss (G : SimpleGraph V) (W : Finset V) (c : V → Bool) : ℕ :=
  ∑ i ∈ W, ∑ j ∈ W, mono G c i j
noncomputable def degree (G : SimpleGraph V) (W : Finset V) (i : V) : ℕ :=
  (W.filter (G.Adj i)).card
noncomputable def bad (G : SimpleGraph V) (W : Finset V) (c : V → Bool) (i : V) : ℕ :=
  ∑ j ∈ W, mono G c i j
noncomputable def diff (G : SimpleGraph V) (c : V → Bool) (i j : V) : ℤ :=
  (if G.Adj i j then 1 else 0) - 2 * (mono G c i j : ℤ)
noncomputable def slack (G : SimpleGraph V) (W : Finset V) (c : V → Bool) (i : V) : ℤ :=
  ∑ j ∈ W, diff G c i j

lemma slackEq (G : SimpleGraph V) (W : Finset V) (c : V → Bool) (i : V) :
    slack G W c i = (degree G W i : ℤ) - 2 * (bad G W c i : ℤ) := by
  unfold slack degree bad diff
  rw [sum_sub_distrib, ← mul_sum, card_filter]
  simp

lemma stable (G : SimpleGraph V) (W : Finset V) (c : V → Bool)
    (best : ∀ b, loss G W c ≤ loss G W b) (S : Finset V) (sub : S ⊆ W) :
    ∑ i ∈ S, ∑ j ∈ S, diff G c i j ≤ ∑ i ∈ S, slack G W c i := by
  let b (i : V) := if i ∈ S then !(c i) else c i
  let f (i j : V) := (if i ∈ S then diff G c i j else 0) -
    (if i ∈ S ∧ j ∈ S then diff G c i j else 0)
  have changeCost (i j : V) :
      (mono G b i j : ℤ) - (mono G c i j : ℤ) = f i j + f j i := by
    by_cases x : i ∈ S <;> by_cases y : j ∈ S <;> by_cases e : G.Adj i j <;>
      cases u : c i <;> cases w : c j <;> simp [f,diff,mono,b,x,y,G.adj_comm j i,e,u,w]
  have nonneg : 0 ≤ ∑ i ∈ W, ∑ j ∈ W, ((mono G b i j : ℤ) - (mono G c i j : ℤ)) := by
    simp_rw [sum_sub_distrib]
    exact sub_nonneg.mpr (by simpa [loss] using (show (loss G W c : ℤ) ≤ loss G W b by exact_mod_cast best b))
  simp_rw [changeCost,sum_add_distrib] at nonneg
  have swap : (∑ i ∈ W, ∑ j ∈ W, f j i) = ∑ i ∈ W, ∑ j ∈ W, f i j := sum_comm
  rw [swap] at nonneg
  have restrictEq (h : V → ℤ) : (∑ i ∈ W, if i ∈ S then h i else 0) = ∑ i ∈ S, h i := by
    rw [← sum_filter,filter_mem_eq_inter,inter_eq_right.mpr sub]
  have row (i : V) : (∑ j ∈ W, f i j) =
      if i ∈ S then slack G W c i - ∑ j ∈ S, diff G c i j else 0 := by
    by_cases a : i ∈ S
    · simp only [f,a,if_true,true_and,sum_sub_distrib,restrictEq,slack]
    · simp [f,a]
  simp_rw [row] at nonneg
  rw [restrictEq,sum_sub_distrib] at nonneg
  omega

noncomputable def leaves (G : SimpleGraph V) (W : Finset V) (c : V → Bool) (i : V) :=
  W.filter (fun j => G.Adj i j ∧ c i ≠ c j ∧ bad G W c j = 2)

lemma star (G : SimpleGraph V) (tri : G.CliqueFree 3) (W : Finset V) (c : V → Bool)
    (best : ∀ b, loss G W c ≤ loss G W b) (small : ∀ i ∈ W, degree G W i ≤ 5)
    (v : V) (hv : v ∈ W) : ((leaves G W c v).card : ℤ) ≤ slack G W c v := by
  let L := leaves G W c v
  have nv : v ∉ L := by simp [L,leaves]
  have sub : insert v L ⊆ W := insert_subset hv (filter_subset _ _)
  have h := stable G W c best (insert v L) sub
  have center (j : V) (hj : j ∈ L) : diff G c v j = 1 := by
    obtain ⟨_,a,b,_⟩ := mem_filter.mp hj
    simp [diff,mono,a,b]
  have leaf (i : V) (hi : i ∈ L) : (∑ j ∈ insert v L, diff G c i j) = 1 := by
    have a := (mem_filter.mp hi).2.1
    have none : (∑ j ∈ L, diff G c i j) = 0 := by
      refine sum_eq_zero fun j hj => ?_
      have b := (mem_filter.mp hj).2.1
      have ne : ¬ G.Adj i j := fun e => tri _ (is3Clique_triple_iff.mpr ⟨a,b,e⟩)
      simp [diff,mono,ne]
    rw [sum_insert nv,none,add_zero]
    simpa only [diff,mono,G.adj_comm v i,show (c v = c i) ↔ (c i = c v) from eq_comm] using center i hi
  have limit : (∑ i ∈ L, slack G W c i) ≤ ∑ _i ∈ L, (1:ℤ) := by
    apply sum_le_sum
    intro i hi
    have deg := small i (mem_filter.mp hi).1
    have two := (mem_filter.mp hi).2.2.2
    rw [slackEq,two]
    omega
  have lv : (∑ j ∈ L, diff G c v j) = ∑ _j ∈ L, (1:ℤ) := sum_congr rfl center
  have ll : (∑ i ∈ L, ∑ j ∈ insert v L, diff G c i j) = ∑ _i ∈ L, (1:ℤ) :=
    sum_congr rfl leaf
  rw [sum_insert nv, sum_insert nv, ll, lv, sum_insert nv,
    show diff G c v v = 0 by simp [diff,mono]] at h
  simp only [sum_const, nsmul_eq_mul, mul_one] at h limit
  change (L.card : ℤ) ≤ slack G W c v
  omega

lemma doubleCount (G : SimpleGraph V) (W : Finset V) (c : V → Bool) :
    (∑ i ∈ W, ((leaves G W c i).card : ℤ)) =
    ∑ j ∈ W, if bad G W c j = 2 then (degree G W j : ℤ) - bad G W c j else 0 := by
  simp only [leaves,card_filter,Nat.cast_sum]
  rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  by_cases b : bad G W c j = 2
  · rw [if_pos b]
    conv_lhs => simp only [b,and_true]
    unfold degree bad
    rw [card_filter,Nat.cast_sum,Nat.cast_sum,← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    by_cases e : G.Adj j i <;> by_cases h : c j = c i <;>
      simp [mono,G.adj_comm i j,e,h,Ne.symm]
  · simp [b]

lemma evenLoss (G : SimpleGraph V) (W : Finset V) (c : V → Bool) :
    ∃ k : ℕ, loss G W c = 2*k := by
  let M : SimpleGraph ↥(W : Set V) := {
    Adj := fun i j => G.Adj i.val j.val ∧ c i.val = c j.val
    symm := ⟨fun _ _ h => ⟨h.1.symm,h.2.symm⟩⟩
    loopless := ⟨fun _ h => h.1.ne rfl⟩ }
  have row (x : ↥(W : Set V)) : (∑ j ∈ W, mono G c x.val j) = M.degree x := by
    rw [Finset.sum_subtype W (fun _ => Iff.rfl)]
    change (∑ j, if M.Adj x j then (1 : ℕ) else 0) = M.degree x
    rw [← sum_filter,← neighborFinset_eq_filter, sum_const,nsmul_eq_mul,mul_one,
      card_neighborFinset_eq_degree]
    simp
  refine ⟨M.edgeFinset.card, ?_⟩
  unfold loss
  rw [Finset.sum_subtype W (fun _ => Iff.rfl)]
  simp_rw [row]
  exact M.sum_degrees_eq_twice_card_edges

/-- In fact the ordered optimum has five times its value at most eight
times the number of vertices, independent of the order-22 specialization. -/
theorem bound (G : SimpleGraph V) (tri : G.CliqueFree 3) (W : Finset V) (c : V → Bool)
    (best : ∀ b, loss G W c ≤ loss G W b) (small : ∀ i ∈ W, degree G W i ≤ 5) :
    5 * loss G W c ≤ 8 * W.card := by
  have stars := sum_le_sum (star G tri W c best small)
  rw [doubleCount] at stars
  have point (i : V) (hi : i ∈ W) :
      slack G W c i - (if bad G W c i = 2 then (degree G W i : ℤ) - bad G W c i else 0)
        + 5 * (bad G W c i : ℤ) ≤ 8 := by
    have nonneg := star G tri W c best small i hi
    rw [slackEq] at nonneg ⊢
    have h := small i hi
    split <;> omega
  have total := sum_le_sum point
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← Nat.cast_sum,sum_const,nsmul_eq_mul] at total
  change 5 * (∑ i ∈ W, bad G W c i) ≤ _
  omega

/-- A cut with at most four fifths of the vertex count in uncut edges.
The loss function counts both orientations of each such edge. -/
theorem degreeFiveBound [Fintype V] (G : SimpleGraph V) (tri : G.CliqueFree 3) (W : Finset V)
    (small : ∀ i ∈ W, (W.filter (G.Adj i)).card ≤ 5) :
    ∃ c : V → Bool, 5 * loss G W c ≤ 8 * W.card := by
  obtain ⟨c,_,opt⟩ := exists_min_image univ (loss G W) univ_nonempty
  exact ⟨c,bound G tri W c (fun b => opt b (mem_univ _)) small⟩

theorem five [Fintype V] (G : SimpleGraph V) (tri : G.CliqueFree 3) (W : Finset V)
    (size : W.card = 22) (small : ∀ i ∈ W, (W.filter (G.Adj i)).card ≤ 5) :
    ∃ c : V → Bool, (∑ i ∈ W, ∑ j ∈ W, if G.Adj i j ∧ c i = c j then (1:ℕ) else 0) ≤ 34 := by
  obtain ⟨c,_,opt⟩ := exists_min_image univ (loss G W) univ_nonempty
  have h := bound G tri W c (fun b => opt b (mem_univ _)) small
  obtain ⟨k,hk⟩ := evenLoss G W c
  refine ⟨c,?_⟩
  change loss G W c ≤ 34
  omega

end Low
