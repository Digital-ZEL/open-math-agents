import DistinctShifts

/- Refining the two-set exchange inside each residue class. -/
namespace DistinctShifts
open Finset
open NumberCube.LastFour (smallest interval)
set_option maxHeartbeats 4000000

def part (a g j : ℤ) (S : Finset ℤ) := S.filter (fun x => (x-a)%g=j)

def block (a g j k : ℤ) := (Icc 0 (0+k-1)).image (fun i => a+j+g*i)

lemma block_ok {a g j k : ℤ} (hg : 0 < g) (hj : j ∈ Ico 0 g) (hk : 0 ≤ k) :
    ((block a g j k).card : ℤ) = k ∧
    2*(∑ x ∈ block a g j k, x) = k*(2*(a+j)+g*(k-1)) ∧
    ∀ x ∈ block a g j k, a ≤ x ∧ (x-a)%g=j := by
  have inj : Function.Injective (fun i : ℤ => a+j+g*i) :=
    fun _ _ h => mul_left_cancel₀ hg.ne' (add_left_cancel h)
  have card : ((Icc 0 (0+k-1)).card : ℤ) = k := by rw [Int.card_Icc]; omega
  unfold block
  refine ⟨by rw [card_image_of_injective _ inj,card],?_,?_⟩
  · rw [sum_image inj.injOn,sum_add_distrib,sum_const,Int.nsmul_eq_mul,card,← mul_sum]
    linarith only [congrArg (fun z => g*z) (interval 0 k hk)]
  intro x hx
  obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
  obtain ⟨lo,lt⟩ := mem_Ico.mp hj
  have nn := mul_nonneg hg.le (mem_Icc.mp hi).1
  constructor
  · omega
  rw [show a+j+g*i-a = j+g*i by ring,Int.add_mul_emod_self_left,Int.emod_eq_of_lt lo lt]

lemma classMin (S : Finset ℤ) {a g j k : ℤ} (hg : 0 < g)
    (hs : ∀ x ∈ S, a ≤ x ∧ (x-a)%g=j) (ks : (S.card : ℤ) = k) :
    k*(2*(a+j)+g*(k-1)) ≤ 2*(∑ x ∈ S, x) := by
  let v := fun x : ℤ => (x-a)/g
  have eq (x) (hx : x ∈ S) : x = a+j+g*v x := by
    have h := Int.emod_add_mul_ediv (x-a) g
    rw [(hs x hx).2] at h
    unfold v
    omega
  have inj : Set.InjOn v ↑S := by
    intro x hx y hy h
    exact (eq x hx).trans (by rw [h,← eq y hy])
  have cv : ((S.image v).card : ℤ) = k := by rw [card_image_of_injOn inj,ks]
  have lo (b) (hb : b ∈ S.image v) : 0 ≤ b := by
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hb
    exact Int.ediv_nonneg (sub_nonneg.mpr (hs x hx).1) hg.le
  have bnd := smallest _ _ _ cv lo
  rw [sum_image inj] at bnd
  have ss : (∑ x ∈ S, x) = ∑ x ∈ S, (a+j+g*v x) := sum_congr rfl eq
  rw [sum_add_distrib,sum_const,Int.nsmul_eq_mul,ks,← mul_sum] at ss
  linarith only [mul_le_mul_of_nonneg_left bnd hg.le,ss]

lemma fiber (A U : Finset ℤ) (a g j h : ℤ) (f : ℤ → ℤ)
    (hg : 0 < g) (hj : j ∈ Ico 0 g)
    (sub : U ⊆ A) (low : ∀ b ∈ A, a ≤ b) (lo : ∀ b ∈ U, a ≤ f b)
    (inj : Set.InjOn f ↑U) (fresh : ∀ b ∈ U, f b ∉ A)
    (same : ∀ b ∈ U, (f b-a)%g = (b-a)%g) :
    2*(∑ b ∈ block a g j (part a g j A).card, b) +
      g*((2*h+1)*(part a g j U).card-h*(h+1)) ≤
    2*(∑ b ∈ part a g j A, b)+(∑ b ∈ part a g j U, (f b-b)) := by
  let P := part a g j A
  let Q := part a g j U
  let k := (P.card : ℤ)
  let r := (Q.card : ℤ)
  have k0 : 0 ≤ k := by unfold k; omega
  have qp : Q ⊆ P := by
    intro b hb
    obtain ⟨m,e⟩ := mem_filter.mp hb
    exact mem_filter.mpr ⟨sub m,e⟩
  have ip : Set.InjOn f ↑Q := inj.mono (by exact_mod_cast (show Q ⊆ U from filter_subset _ _))
  have dj : Disjoint P (Q.image f) := by
    refine disjoint_left.mpr ?_
    intro x hx hz
    obtain ⟨b,hb,rfl⟩ := mem_image.mp hz
    exact fresh b (mem_filter.mp hb).1 (mem_filter.mp hx).1
  have lp (x) (hx : x ∈ P) : a ≤ x ∧ (x-a)%g=j :=
    ⟨low x (mem_filter.mp hx).1,(mem_filter.mp hx).2⟩
  have left := classMin (P \ Q) (a:=a) (j:=j) (k:=k-r) hg
    (fun x hx => lp x (mem_sdiff.mp hx).1) (by
      have := card_sdiff_add_card_eq_card qp
      unfold k r
      omega)
  have right := classMin (P ∪ Q.image f) (a:=a) (j:=j) (k:=k+r) hg (by
      intro x hx
      rcases mem_union.mp hx with e|e
      · exact lp x e
      obtain ⟨b,hb,rfl⟩ := mem_image.mp e
      obtain ⟨m,e⟩ := mem_filter.mp hb
      exact ⟨lo b m,(same b m).trans e⟩)
    (by rw [card_union_of_disjoint dj,card_image_of_injOn ip,Nat.cast_add])
  rw [sum_union dj,sum_image ip] at right
  have erase := sum_sdiff (f:=fun x : ℤ => x) qp
  have bal : (2*h+1)*r-h*(h+1) ≤ r*r := by
    rcases le_or_gt r h with e|e
    · nlinarith [mul_nonneg (sub_nonneg.mpr e) (show 0 ≤ h+1-r by omega)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr e.le) (show 0 ≤ r-h-1 by omega)]
  have val := (block_ok (a:=a) hg hj k0).2.1
  change 2*(∑ b ∈ block a g j k, b) + g*((2*h+1)*r-h*(h+1)) ≤
    2*(∑ b ∈ P, b)+(∑ b ∈ Q, (f b-b))
  rw [sum_sub_distrib]
  linarith only [left,right,erase,val,mul_le_mul_of_nonneg_left bal hg.le]

lemma parts_sum (S : Finset ℤ) (a g : ℤ) (hg : 0 < g) (f : ℤ → ℤ) :
    (∑ j ∈ Ico 0 g, ∑ b ∈ part a g j S, f b) = ∑ b ∈ S, f b :=
  sum_fiberwise_of_maps_to (g:=fun b => (b-a)%g)
    (fun _ _ => mem_Ico.mpr ⟨Int.emod_nonneg _ hg.ne',Int.emod_lt_of_pos _ hg⟩) f

lemma parts_card (S : Finset ℤ) (a g : ℤ) (hg : 0 < g) :
    (∑ j ∈ Ico 0 g, ((part a g j S).card:ℤ)) = S.card := by
  have h := parts_sum S a g hg (fun _ => 1)
  simpa only [sum_const,Int.nsmul_eq_mul,mul_one] using h

/-- Residue-sensitive strengthening of the window theorem. Optimize by taking
    h = floor(r/g). The gain over r squared is (r mod g)*(g - r mod g). -/
theorem modular (A U : Finset ℤ) (a g h : ℤ) (f : ℤ → ℤ) (hg : 0 < g)
    (sub : U ⊆ A) (low : ∀ b ∈ A, a ≤ b) (lo : ∀ b ∈ U, a ≤ f b)
    (inj : Set.InjOn f ↑U) (fresh : ∀ b ∈ U, f b ∉ A)
    (same : ∀ b ∈ U, (f b-a)%g = (b-a)%g) :
    let k := (A.card : ℤ)
    let r := (U.card : ℤ)
    k*(2*a+k-1) + g*((2*h+1)*r-g*(h*(h+1))) ≤
      2*(∑ b ∈ A, b)+(∑ b ∈ U, (f b-b)) := by
  let J := Ico 0 g
  let B := fun j => block a g j (part a g j A).card
  have prop (j) (hj : j ∈ J) := block_ok (a:=a) hg hj
    (show 0 ≤ ((part a g j A).card : ℤ) by omega)
  have dis : (↑J : Set ℤ).PairwiseDisjoint B := by
    intro i hi j hj ne
    refine disjoint_left.mpr ?_
    intro b h1 h2
    exact ne (((prop i hi).2.2 b h1).2.symm.trans ((prop j hj).2.2 b h2).2)
  have size : ((J.biUnion B).card : ℤ) = A.card := by
    rw [card_biUnion dis,Nat.cast_sum]
    exact (sum_congr rfl (fun j hj => (prop j hj).1)).trans (parts_card A a g hg)
  have lower (b) (hb : b ∈ J.biUnion B) : a ≤ b := by
    obtain ⟨j,hj,h⟩ := mem_biUnion.mp hb
    exact ((prop j hj).2.2 b h).1
  have base := smallest _ _ _ size lower
  rw [sum_biUnion dis] at base
  have length : (J.card : ℤ) = g := by unfold J; rw [Int.card_Ico]; omega
  have total := sum_le_sum (s:=J) (fun j hj => fiber A U a g j h f hg hj sub low lo inj fresh same)
  rw [sum_add_distrib,sum_add_distrib,← mul_sum,← mul_sum,← mul_sum,sum_sub_distrib,
    ← mul_sum,sum_const,Int.nsmul_eq_mul,length] at total
  unfold J at total
  rw [parts_card U a g hg,parts_sum A a g hg,parts_sum U a g hg] at total
  exact le_trans (add_le_add_left base _) total

end DistinctShifts
