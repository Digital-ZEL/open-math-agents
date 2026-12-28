import EvenSix
import ThreeGap

namespace NumberCube.EvenSix
open Finset SixNine ThreeGap

/-- The variable m counts six-cycles after the fixed rows. -/
def rows (r : ℤ) : (List ℤ → List ℤ) → ℤ → ℤ → Prop :=
  if r = 0 then has0 else if r = 1 then has1 else has2

def holes (P : ℤ → Prop) (T m r : ℤ) : Prop :=
  if r = 0 then ThreeGap.Triple P (2*T+4*m+17)
  else if r = 1 then ThreeGap.Triple P (2*T+4*m+7) ∧ ThreeGap.Triple P (2*T+5*m+22)
  else ThreeGap.Triple P (2*T+4*m+12) ∧ ThreeGap.Triple P (2*T+7*m+16)

def Realizes (P : ℤ → Prop) (T N c m k r : ℤ) : Prop :=
  (∀ x, rows r id m x → P (T+x)) ∧
  (∀ y, rows r edges m y → P (2*T+y)) ∧
  holes P T m r ∧
  (∀ i : ℤ, 0 ≤ i → T+c+3*i < T+N-c-3*k-(if r=0 then 3 else 6) →
    ThreeGap.Triple P (T+c+3*i)) ∧
  (∀ i : ℤ, 0 ≤ i → i < k → ThreeGap.Triple P (T+N-3*k+3*i))

private theorem at_triple {P : ℤ → Prop} {u x : ℤ} (h : ThreeGap.Triple P u)
    (lo : u ≤ x) (hi : x < u+3) : P x := by
  rcases h with ⟨a,b,c⟩
  rcases show x = u ∨ x = u+1 ∨ x = u+2 by omega with h|h|h <;> rwa [h]

set_option maxHeartbeats 8000000

private theorem cover {P : ℤ → Prop} {T N c m k r : ℤ} (hm : 0 ≤ m)
    (hc : c = 6*m+30-6*r) (hr : 0 ≤ r ∧ r ≤ 2)
    (ht : 2*(T+3*k+r)+3*c = 2*N)
    (inc : Realizes P T N c m k r)
    {x : ℤ} (lo : T ≤ x) (hi : x < T+N) : P x := by
  obtain ⟨single, edge, gap, middle, top⟩ := inc
  by_cases small : x < T+c
  · have hv : rows r id m (x-T) := by
      obtain ⟨u, _, v, _, w, _⟩ := label_sets m (x-T) hm
      rcases (show r = 0 ∨ r = 1 ∨ r = 2 by omega) with h|h|h
      · simp only [h, rows, if_true]; exact u.mpr (by omega)
      · simp [h, rows]; exact v.mpr (by omega)
      · simp [h, rows]; exact w.mpr (by omega)
    simpa using single (x-T) hv
  by_cases bottom : x < T+N-c-3*k-(if r=0 then 3 else 6)
  · exact at_triple (middle ((x-T-c)/3) (by omega) (by omega)) (by omega) (by omega)
  by_cases large : T+N-3*k ≤ x
  · exact at_triple (top ((x-(T+N-3*k))/3) (by omega) (by omega)) (by omega) (by omega)
  let y := x-2*T
  have hy : y = x-2*T := rfl
  have useEdge (h : rows r edges m y) : P x := by
    convert edge y h using 1
    omega
  obtain ⟨_, u, _, v, _, w⟩ := label_sets m y hm
  rcases (show r = 0 ∨ r = 1 ∨ r = 2 by omega) with h|h|h
  · simp [h, holes] at gap
    simp [h, rows] at useEdge
    simp [h] at bottom
    by_cases a : 4*m+17 ≤ y ∧ y ≤ 4*m+19
    · exact at_triple gap (by omega) (by omega)
    exact useEdge (u.mpr (by omega))
  · simp [h, holes] at gap
    simp [h, rows] at useEdge
    simp [h] at bottom
    by_cases a : 4*m+7 ≤ y ∧ y ≤ 4*m+9
    · exact at_triple gap.1 (by omega) (by omega)
    by_cases b : 5*m+22 ≤ y ∧ y ≤ 5*m+24
    · exact at_triple gap.2 (by omega) (by omega)
    exact useEdge (v.mpr (by omega))
  · simp [h, holes] at gap
    simp [h, rows] at useEdge
    simp [h] at bottom
    by_cases a : 4*m+12 ≤ y ∧ y ≤ 4*m+14
    · exact at_triple gap.1 (by omega) (by omega)
    by_cases b : 7*m+16 ≤ y ∧ y ≤ 7*m+18
    · exact at_triple gap.2 (by omega) (by omega)
    exact useEdge (w.mpr (by omega))

/-- Optimality conditional on the support and the specified line incidences. -/
theorem minimum {n s : ℕ} {a c m k r : ℤ} (hn : 3 ≤ n)
    (hm : 0 ≤ m) (hc : c = 6*m+30-6*r)
    (hsz : c = 15*(n:ℤ)^2 - 9*s) (hl : 2*c ≤ 3*(n:ℤ)^2)
    (_hk : 0 ≤ k) (hr : 0 ≤ r ∧ r ≤ 2) (he : 3*k+r ≤ 12) (ha : 0 < endStart n a)
    (ht : 2*(endStart n a + 3*k+r)+3*c = 6*(n:ℤ)^2)
    (X : Free.Array3 ℤ n) (hs : Free.support X = s)
    (inc : Realizes (fun x => ∃ l, Free.line X l = x)
      (endStart n a) (3*(n:ℤ)^2) c m k r) :
    IsLeast (fixedSupport n a) s := by
  refine ⟨?_, ?_⟩
  case refine_2 =>
    intro u hu
    have h : 9 ≤ (n:ℤ)^2 := by
      have : 3 ≤ (n:ℤ) := by exact_mod_cast hn
      nlinarith
    have low := deficit_lower (q := c+9) hu ha (by omega) (by omega) (by omega)
    omega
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
    obtain ⟨l,hl⟩ := cover hm hc hr (by omega) inc hx.1 (show x < _ by omega)
    exact mem_image.mpr ⟨l, mem_univ _, hl⟩
  refine ⟨X, ?_, eq, hs⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, eq]
  exact card

end NumberCube.EvenSix
