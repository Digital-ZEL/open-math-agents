import BaseCut
import AnyMove
/-! Transport an arbitrary matrix cut back to the pivot remainder. -/
namespace BaseCut
open Nine Finset SimpleGraph Gain Support
open scoped Classical
set_option maxHeartbeats 6000000
variable {n : ℕ} (G : SimpleGraph V) (T : Finset V) (e : Fin n ≃ ↥(T : Set V))

def matrix : Matrix n := fun x y => G.Adj (e x).val (e y).val
def send (S : Part n) := S.image fun x => (e x).val
def pull (J : Finset V) := univ.filter fun x => (e x).val ∈ J

lemma sumLabel (f : V → ℕ) : (∑ x ∈ T, f x) = ∑ i, f (e i).val := by
  rw [Finset.sum_subtype T (fun _ => Iff.rfl)]
  exact (Fintype.sum_equiv e _ _ (fun _ => rfl)).symm

lemma degrees (i : Fin n) : d G T (e i).val = deg (matrix G T e) i := by
  unfold d deg
  rw [card_filter,card_filter,sumLabel T e]
  rfl

lemma volume : vol G T = ∑ i, deg (matrix G T e) i := by
  rw [vol,sumLabel T e]
  exact sum_congr rfl fun i _ => degrees G T e i

lemma send_mem (S : Part n) (x : Fin n) : (e x).val ∈ send T e S ↔ x ∈ S := by
  constructor
  · intro h
    obtain ⟨y,hy,eq⟩ := mem_image.mp h
    exact e.injective (Subtype.ext eq) ▸ hy
  · exact fun h => mem_image.mpr ⟨x,h,rfl⟩

lemma subset (S : Part n) : send T e S ⊆ T := by
  intro x hx
  obtain ⟨y,_,rfl⟩ := mem_image.mp hx
  exact (e y).property

lemma prices (J : Finset V) (sub : J ⊆ T) (S : Part n) :
    fee J (send T e S) = price (pull T e J) S := by
  have l : J ∩ send T e S = T.filter fun x => x ∈ J ∧ x ∈ send T e S := by
    ext x
    simp only [mem_inter,mem_filter]
    exact ⟨fun h => ⟨sub h.1,h⟩,fun h => h.2⟩
  have r : J \ send T e S = T.filter fun x => x ∈ J ∧ x ∉ send T e S := by
    ext x
    simp only [mem_sdiff,mem_filter]
    exact ⟨fun h => ⟨sub h.1,h⟩,fun h => h.2⟩
  have l' : pull T e J ∩ S = univ.filter fun x => (e x).val ∈ J ∧ x ∈ S := by
    ext x
    simp [pull]
  have r' : pull T e J \ S = univ.filter fun x => (e x).val ∈ J ∧ x ∉ S := by
    ext x
    simp [pull]
  unfold fee price
  rw [l,r,l',r']
  simp only [card_filter,sumLabel T e,send_mem]

lemma internal (S : Part n) : inside G T (send T e S) = cost (matrix G T e) S := by
  unfold inside cost matrix
  simp only [sumLabel T e,send_mem]

theorem transfer {a : ℕ} (I : Finset V) (A : V → Finset V) (arr : Arrangement G T a I A)
    (pos : 0 < a) (cert : Weights (matrix G T e) a) :
    ∃ S ⊆ T, inside G T S + 2 * ∑ j ∈ I, fee (A j) S ≤ 34 := by
  have ind : ∀ i ∈ I, free (matrix G T e) (pull T e (A i)) := by
    intro i hi x hx y hy
    exact (arr.2.1 i hi).1.2.1 _ (mem_filter.mp hx).2 _ (mem_filter.mp hy).2
  rw [← arr.1] at cert pos
  obtain ⟨S,h⟩ := BaseCut.choose _ I _ (card_pos.mp pos) ind cert
  have eq := Six.splitLoss G T _ (subset T e S)
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  have bills : (∑ i ∈ I, fee (A i) (send T e S)) = ∑ i ∈ I, price (pull T e (A i)) S :=
    sum_congr rfl fun i hi => prices T e _ (arr.2.1 i hi).1.1 S
  refine ⟨send T e S,subset T e S,?_⟩
  rw [← internal G T e] at h
  omega
end BaseCut
