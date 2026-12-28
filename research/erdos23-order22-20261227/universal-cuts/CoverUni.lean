import Cut27
import Just13
import Just14
import LiftRow13
import LiftRow14

namespace UniformCover
open Nine Finset SimpleGraph Gain Support Complement22
open scoped Classical
set_option maxHeartbeats 4000000

def Hit13 (L : List Core13.Row) (G : SimpleGraph V) (T : SetV) : Prop :=
  ∃ r ∈ L, ∃ e : Core13.I ≃ ↥(T : Set V),
    ∀ x y, G.Adj (e x).val (e y).val ↔ Core13.edge r.g x y = true

def Hit14 (L : List Core14.Row) (G : SimpleGraph V) (T : SetV) : Prop :=
  ∃ r ∈ L, ∃ e : Core14.I ≃ ↥(T : Set V),
    ∀ x y, G.Adj (e x).val (e y).val ↔ Core14.edge r.g x y = true

def Outside13 (L : List Core13.Row) : Prop :=
  ∀ (G : SimpleGraph V) (T : SetV), Conditions G T 8 → vol G T ≤ 54 → ¬ Core13.Listed G T →
    ¬ Hit13 L G T → ∀ I A, Arrangement G T 8 I A → FamilyScreen G T I A →
      ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ I, fee (A j) S ≤ 34

def Outside14 (L : List Core14.Row) : Prop :=
  ∀ (G : SimpleGraph V) (T : SetV), Conditions G T 7 → vol G T ≤ 54 → ¬ Core14.Listed G T →
    ¬ Hit14 L G T → ∀ I A, Arrangement G T 7 I A → FamilyScreen G T I A →
      ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ I, fee (A j) S ≤ 34

theorem eight (L : List Core13.Row) (ok : L.all Quick13.good = true)
    (out : Outside13 L) : Down28.Eight := by
  intro G T c b old I A arr screen
  by_cases hit : Hit13 L G T
  · obtain ⟨r,hr,e,eq⟩ := hit
    refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r (List.all_eq_true.mp ok r hr)) e eq
    intro j hj
    have p := (arr.2.1 j hj).1
    exact ⟨p.1,p.2.1⟩
  exact out G T c b old hit I A arr screen

theorem seven (L : List Core14.Row) (ok : L.all Quick14.good = true)
    (out : Outside14 L) : CutSeven27.Seven := by
  intro G T c b old I A arr screen
  by_cases hit : Hit14 L G T
  · obtain ⟨r,hr,e,eq⟩ := hit
    refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r (List.all_eq_true.mp ok r hr)) e eq
    intro j hj
    have p := (arr.2.1 j hj).1
    exact ⟨p.1,p.2.1⟩
  exact out G T c b old hit I A arr screen
end UniformCover
