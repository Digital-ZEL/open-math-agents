import Shifted

namespace NumberCube.ThreeGap
open Finset

/-- A consecutive triple recorded by its first value. -/
def Triple (P : ℤ → Prop) (u : ℤ) : Prop := P u ∧ P (u+1) ∧ P (u+2)

/-- The scaled start drops by 3k+r, with 0 ≤ r ≤ 2.
    The ordinary cycle labeling covers [0,c). The second omits three
    adjacent edge sums in a longer interval. Reflect it when r = 2. -/
def Cycles (P : ℤ → Prop) (T c q r : ℤ) : Prop :=
  (∀ x : ℤ, 0 ≤ x → x < c → P (T+x)) ∧
  (∀ y : ℤ, (if r = 0 then 0 ≤ y ∧ y < c
             else -2 ≤ y ∧ y ≤ c ∧ (y < q-2 ∨ q < y)) →
      P (2*T + (c-1)/2 + if r = 2 then c-1-y else y))

/-- The three possible groups of triples fill the remaining lines. -/
def Frame (P : ℤ → Prop) (T N c q k r : ℤ) : Prop :=
  let b := T+N-c-3*k
  (∀ i : ℤ, 0 ≤ i → T+c+3*i < b-(if r = 0 then 0 else 3) →
    Triple P (T+c+3*i)) ∧
  (r ≠ 0 → Triple P (b + (if r = 1 then q else 2*q) - 3)) ∧
  (∀ i : ℤ, 0 ≤ i → i < k → Triple P (T+N-3*k+3*i))

private theorem at_triple {P : ℤ → Prop} {u x : ℤ} (h : Triple P u)
    (lo : u ≤ x) (hi : x < u+3) : P x := by
  rcases h with ⟨a,b,c⟩
  rcases show x = u ∨ x = u+1 ∨ x = u+2 by omega with h|h|h <;> rwa [h]

set_option maxHeartbeats 4000000 in
private theorem cover {P : ℤ → Prop} {T N c q k r : ℤ} (hc : c = 3*q)
    (ht : 2*(T+3*k+r)+3*c = 2*N+1) (hr : 0 ≤ r ∧ r ≤ 2)
    (cy : Cycles P T c q r) (fr : Frame P T N c q k r)
    {x : ℤ} (lo : T ≤ x) (hi : x < T+N) : P x := by
  obtain ⟨single,edge⟩ := cy
  obtain ⟨middle,hole,top⟩ := fr
  by_cases small : x < T+c
  · simpa using single (x-T) (by omega) (by omega)
  by_cases bottom : x < T+N-c-3*k-(if r = 0 then 0 else 3)
  · exact at_triple (middle ((x-T-c)/3) (by omega) (by omega)) (by omega) (by omega)
  by_cases large : T+N-3*k ≤ x
  · exact at_triple (top ((x-(T+N-3*k))/3) (by omega) (by omega)) (by omega) (by omega)
  let y := x - (2*T + (c-1)/2)
  by_cases zero : r = 0
  · have h := edge y (by rw [if_pos zero]; unfold y; omega)
    convert h using 1
    rw [if_neg (by omega : r ≠ 2)]
    unfold y
    omega
  let z := if r = 2 then c-1-y else y
  by_cases skip : q-2 ≤ z ∧ z ≤ q
  · apply at_triple (hole zero)
    all_goals unfold z y at skip; split_ifs at * <;> omega
  have h := edge z (by rw [if_neg zero]; unfold z y at *; split_ifs at * <;> omega)
  convert h using 1
  unfold z y
  split_ifs <;> omega

/-- Conditional certificate for a fourteen-start band. The two predicates
    describe line incidences to be checked in the supplied construction. -/
theorem minimum {n s : ℕ} {a c q k r : ℤ} (hn : 3 ≤ n)
    (hc : c = 15*(n:ℤ)^2 - 9*s) (hq : c = 3*q) (hp : 0 < c)
    (hl : 2*c ≤ 3*(n:ℤ)^2) (_hk : 0 ≤ k) (hr : 0 ≤ r ∧ r ≤ 2)
    (he : 3*k+r ≤ 13) (ha : 0 < endStart n a)
    (ht : 2*(endStart n a + 3*k+r)+3*c = 6*(n:ℤ)^2+1)
    (X : Free.Array3 ℤ n) (hs : Free.support X = s)
    (cy : Cycles (fun x => ∃ l, Free.line X l = x) (endStart n a) c q r)
    (fr : Frame (fun x => ∃ l, Free.line X l = x) (endStart n a) (3*(n:ℤ)^2) c q k r) :
    IsLeast (fixedSupport n a) s := by
  refine ⟨?_, fun _ hu => shifted_lower hn ha (by omega) (by omega) he (by omega) hu⟩
  rw [folded n a]
  let T := endStart n a
  have card : (Icc T (T+3*(n:ℤ)^2-1)).card = (univ : Finset (Line n)).card := by
    rw [Int.card_Icc, card_univ]
    simp only [Line, Fintype.card_prod, Fintype.card_fin]
    have h : 3*(n:ℤ)^2 = ((3*n*n : ℕ) : ℤ) := by push_cast; ring
    rw [h]
    rw [show T + ((3*n*n : ℕ) : ℤ) - 1 + 1 - T = ((3*n*n : ℕ) : ℤ) by ring]
    rw [Int.toNat_natCast]
    ring
  have eq : univ.image (Free.line X) = Icc T (T+3*(n:ℤ)^2-1) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq card.symm)
    intro x hx
    rw [mem_Icc] at hx
    dsimp [T] at hx
    obtain ⟨l,hl⟩ := cover hq (by omega) hr cy fr hx.1 (show x < _ by omega)
    exact mem_image.mpr ⟨l, mem_univ _, hl⟩
  refine ⟨X, ?_, eq, hs⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, eq]
  exact card

end NumberCube.ThreeGap
