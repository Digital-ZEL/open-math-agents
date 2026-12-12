import LowVertex
import Scope
/-! Reduction for arbitrary 22-vertex triangle-free graphs. The middle
degree statement is an explicit premise and is not discharged here. -/
namespace Bridge
open Finset SimpleGraph PivotCover
open scoped Classical
def Middle : Prop :=
  ∀ (G : SimpleGraph V) (W : Finset V), W.card = 22 → G.CliqueFree 3 → Supported G W →
    Saturated G W → ∀ v ∈ W, (∀ i ∈ W, deg G W i ≤ deg G W v) →
      6 ≤ deg G W v → deg G W v ≤ 10 →
      ((∀ i ∈ W, 4 ≤ deg G W i) ∨ 8 ≤ deg G W v ∨
        (deg G W v = 7 ∧ ∃ u ∈ W, deg G W u = 3)) → Goal G W

theorem reduction (middle : Middle) (K : SimpleGraph V) (W : Finset V)
    (size : W.card = 22) (tri : K.CliqueFree 3) (supp : Supported K W) : Goal K W := by
  let S : Set (SimpleGraph V) := {G | G.CliqueFree 3 ∧ Supported G W}
  obtain ⟨G,sub,hg⟩ := (Set.toFinite S).exists_le_maximal (a:=K) ⟨tri,supp⟩
  have sat : Saturated G W := fun H e t s => le_antisymm (hg.2 ⟨t,s⟩ e) e
  have t := hg.1.1
  have s := hg.1.2
  suffices h : Goal G W by
    obtain ⟨c,hc⟩ := h
    refine ⟨c,le_trans ?_ hc⟩
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    split
    · rename_i a
      rw [if_pos (show G.Adj i j ∧ c i = c j from ⟨sub a.1,a.2⟩)]
    · exact Nat.zero_le _
  obtain ⟨v,hv,hi⟩ := exists_max_image W (deg G W) (card_pos.mp (by omega))
  by_cases small : deg G W v ≤ 5
  · exact Scope.bothEnds G W t size (Or.inl fun i h => (hi i h).trans small)
  by_cases big : 11 ≤ deg G W v
  · exact Scope.bothEnds G W t size (Or.inr ⟨v,hv,big⟩)
  refine middle G W size t s sat v hv hi (by omega) (by omega) ?_
  by_cases h : ∀ i ∈ W, 4 ≤ deg G W i
  · exact Or.inl h
  push Not at h
  obtain ⟨u,hu,low⟩ := h
  by_cases high : 8 ≤ deg G W v
  · exact Or.inr (Or.inl high)
  have a := reach G W t s sat u hu _ hi
  rw [size] at a
  have p := Scalar.reach _ _ (by omega : deg G W v ≤ 7) (by omega : deg G W u ≤ 3) a
  exact Or.inr (Or.inr ⟨p.2,u,hu,p.1⟩)
end Bridge
namespace Rings22
open Finset SimpleGraph Bridge PivotCover
open scoped Classical
variable {G : Graph} {W X Y Z B C : Bag} {u a b c : V}
/-- The only remaining premises correspond exactly to the two external searches. -/
def Residual : Prop :=
  ∀ (G : Graph) (W : Bag), W.card = 22 → G.CliqueFree 3 → Supported G W →
    Saturated G W → ∀ v ∈ W, (∀ i ∈ W, deg G W i ≤ deg G W v) →
      ((6 ≤ deg G W v ∧ deg G W v ≤ 7 ∧ ∀ i ∈ W, 4 ≤ deg G W i) ∨
       (8 ≤ deg G W v ∧ deg G W v ≤ 10)) → Goal G W

theorem reduce22 (pending : Residual) (size : W.card = 22) (tri : G.CliqueFree 3)
    (supp : Supported G W) : Goal G W := by
  refine Bridge.reduction ?_ G W size tri supp
  intro H T sz t su sa v hv hi lo top _
  by_cases high : 8 ≤ deg H T v
  · exact pending H T sz t su sa v hv hi (Or.inr ⟨high,top⟩)
  by_cases all : ∀ i ∈ T, 4 ≤ deg H T i
  · exact pending H T sz t su sa v hv hi (Or.inl ⟨lo,by omega,all⟩)
  push Not at all
  obtain ⟨j,hj,d⟩ := all
  exact lowVertex sz t su sa (fun i hi' => (hi i hi').trans (by omega)) hj (by omega)
end Rings22
#print axioms Rings22.reduce22
