import JoiningTiles
import EmbedTile
import IdemLatin

namespace NumberCube.Frame
open Finset
variable {m r : ℕ}

def block (i : Fin m) (u : Fin 3) : Fin (3*m+r) :=
  ⟨3*i.val+u.val, by omega⟩

def padded (i : Fin m) (u : Fin (3+r)) : Fin (3*m+r) :=
  if h : u.val < 3 then block i ⟨u.val,h⟩ else ⟨3*m+(u.val-3), by omega⟩

lemma block_inj (i : Fin m) : Function.Injective (block (r:=r) i) := by
  intro x y he
  exact Fin.ext (Nat.add_left_cancel (congrArg Fin.val he))

lemma padded_inj (i : Fin m) : Function.Injective (padded (r:=r) i) := by
  intro x y he
  have h := congrArg Fin.val he
  simp only [padded,block] at h
  split_ifs at h <;> simp only at h <;> omega

/-- On a line with one coordinate in the shared hole, use the ordinary
coordinate twice. Lines entirely in the hole belong to group zero. -/
def owner (x y : Fin (3*m+r)) : ℕ :=
  if x.val < 3*m then x.val/3 else if y.val < 3*m then y.val/3 else 0

def groupPair (m r : ℕ) (l : Line (3*m+r)) : ℕ × ℕ :=
  (owner (m:=m) (r:=r) l.2.1 l.2.2,owner (m:=m) (r:=r) l.2.2 l.2.1)

def key (L : Fin m → Fin m → Fin m) (i j : Fin m) (d : Fin 3) : ℕ × ℕ :=
  if d = 0 then (j.val,(L i j).val)
  else if d = 1 then (i.val,(L i j).val)
  else (i.val,j.val)

def region (r : ℕ) (L : Fin m → Fin m → Fin m) (p : Fin m × Fin m)
    (l : Line (3*m+r)) : Prop := groupPair m r l = key L p.1 p.2 l.1

lemma disjoint_regions (L : Fin m → Fin m → Fin m)
    (hr : ∀ i, Function.Bijective (L i))
    (hc : ∀ j, Function.Bijective (fun i => L i j))
    (i j : Fin m × Fin m) (l : Line (3*m+r))
    (hi : region r L i l) (hj : region r L j l) : i = j := by
  have he : key L i.1 i.2 l.1 = key L j.1 j.2 l.1 := hi.symm.trans hj
  rcases i with ⟨x,y⟩
  rcases j with ⟨z,w⟩
  simp only [key] at he
  split_ifs at he <;> simp only [Prod.mk.injEq,Fin.val_inj] at he
  · obtain ⟨rfl,h⟩ := he
    exact Prod.ext ((hc y).1 h) rfl
  · obtain ⟨rfl,h⟩ := he
    exact Prod.ext rfl ((hr x).1 h)
  exact Prod.ext he.1 he.2

lemma owner_block (i j : Fin m) (x y : Fin 3) :
    owner (m:=m) (r:=r) (block i x) (block j y) = i.val := by
  have h : (block (r:=r) i x).val < 3*m := by
    change 3*i.val+x.val < 3*m
    omega
  unfold owner
  rw [if_pos h]
  change (3*i.val+x.val)/3 = i.val
  omega

lemma ordinary (L : Fin m → Fin m → Fin m) (i j : Fin m) :
    Piece (region r L (i,j)) 9 15 := by
  refine embed_tile (tile_full full_three) (block i) (block j) (block (L i j))
    (block_inj _) (block_inj _) (block_inj _) ?_
  rintro ⟨d,x,y⟩ _
  fin_cases d <;> simp [region,groupPair,key,sendLine,owner_block]

lemma owner_padded (i : Fin m) (x y : Fin (3+r))
    (h : i.val = 0 ∨ x.val < 3 ∨ y.val < 3) :
    owner (m:=m) (r:=r) (padded i x) (padded i y) = i.val := by
  have specs (z : Fin (3+r)) : ((padded i z).val < 3*m ↔ z.val < 3) ∧
      (z.val < 3 → (padded i z).val / 3 = i.val) := by
    by_cases hz : z.val < 3
    · rw [padded,dif_pos hz]
      change (3*i.val+z.val < 3*m ↔ _) ∧ (_ → (3*i.val+z.val)/3 = _)
      omega
    rw [padded,dif_neg hz]
    change (3*m+(z.val-3) < 3*m ↔ _) ∧ _
    exact ⟨by omega,fun hh => (hz hh).elim⟩
  have := specs x
  have := specs y
  unfold owner
  split_ifs <;> omega

lemma diagonal {s h : ℕ} (L : Fin m → Fin m → Fin m) (hd : ∀ i, L i i = i)
    (i : Fin m) (T : Tile (3+r) h s) (hi : i.val = 0 ∨ h = r) :
    Piece (region r L (i,i)) ((3+r)*(3+r)-h*h) s := by
  refine embed_tile T (padded i) (padded i) (padded i)
    (padded_inj _) (padded_inj _) (padded_inj _) ?_
  rintro ⟨d,x,y⟩ hx
  change x.val < 3+r-h ∨ y.val < 3+r-h at hx
  have e := owner_padded i x y (by omega)
  have e' := owner_padded i y x (by omega)
  fin_cases d <;> simp [region,groupPair,key,sendLine,hd,e,e']

/-- A final 2 × 2 × 2 cube occupies precisely the hole. -/
lemma fill_two {n s : ℕ} (hn : 2 ≤ n) (T : Tile n 2 s) : Complete n (s+7) := by
  have a : Piece (Active n 2) (n*n-2*2) s := by
    refine embed_tile T id id id Function.injective_id Function.injective_id
      Function.injective_id ?_
    rintro ⟨d,x,y⟩ h
    fin_cases d <;> exact h
  let E : Fin 2 → Fin n := fun x => ⟨n-2+x.val,by omega⟩
  have he : Function.Injective E := by
    intro x y hx
    exact Fin.ext (Nat.add_left_cancel (congrArg Fin.val hx))
  have b : Piece (fun l => ¬Active n 2 l) 4 7 := by
    refine embed_tile (tile_full full_two) E E E he he he ?_
    rintro ⟨d,x,y⟩ _
    fin_cases d <;> simp [Active,sendLine,E]
  have h := combine a b (fun _ h e => e h)
  have hnn := Nat.mul_le_mul hn hn
  rw [show n*n-2*2+4 = n*n by omega] at h
  exact complete_of_piece h

end NumberCube.Frame
