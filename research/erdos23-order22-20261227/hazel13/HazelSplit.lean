import HazelJoint
/-! Partition the budget rejections by the older intersection test. -/
namespace HazelSplit
open PrefixTree DuoSeven HazelJoint
def oldTest (E : Edges 14) := Crown.reject 0 7 36 12 E
def newTest (E : Edges 14) := Duo.reject 0 7 36 12 E (pick E)
theorem partition :
    combined.length = 46 ∧ combined.Nodup ∧
    combined.filter oldTest = overlap.map unpack ∧
    combined.filter (fun E => !oldTest E) = DuoSeven.masks.map unpack ∧
    overlap.length = 39 ∧ DuoSeven.masks.length = 7 ∧
    ∀ E ∈ combined, newTest E = true ∧ ¬ ∃ H : BaseCut.Matrix 14,
      RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 12 = E := by
  have fresh : ∀ E ∈ DuoSeven.masks.map unpack, newTest E = true ∧ oldTest E = false := by
    intro E he
    obtain ⟨m,hm,rfl⟩ := List.mem_map.mp he
    obtain ⟨p,q⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp DuoSeven.checked m hm)
    exact ⟨(Bool.and_eq_true_iff.mp p).1, by simpa [oldTest] using q⟩
  have common : ∀ E ∈ overlap.map unpack, newTest E = true ∧ oldTest E = true := by
    intro E he
    obtain ⟨m,hm,rfl⟩ := List.mem_map.mp he
    exact Bool.and_eq_true_iff.mp (List.all_eq_true.mp HazelJoint.checked m hm)
  have keep (p : Edges 14 → Bool) (xs : List (Edges 14)) (b : Bool)
      (h : ∀ x ∈ xs, p x = b) : xs.filter p = if b then xs else [] := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      have hx := h x (by simp)
      have tail := ih (fun y hy => h y (by simp [hy]))
      cases b <;> simp [hx,tail]
  obtain ⟨a,b,c,d⟩ := HazelJoint.exclusions
  refine ⟨b,c,?_,?_,a,rfl,?_⟩
  · rw [combined,List.map_append,List.filter_append,
        keep oldTest _ false (fun x h => (fresh x h).2),
        keep oldTest _ true (fun x h => (common x h).2)]
    simp
  · rw [combined,List.map_append,List.filter_append,
        keep _ _ true (fun x h => by simp [(fresh x h).2]),
        keep _ _ false (fun x h => by simp [(common x h).2])]
    simp
  intro E he
  refine ⟨?_,d E he⟩
  rw [combined,List.map_append] at he
  exact (List.mem_append.mp he).elim (fun h => (fresh E h).1) (fun h => (common E h).1)
end HazelSplit
