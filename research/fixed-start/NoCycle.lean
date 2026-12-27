import Shifts

namespace NumberCube
namespace CycleSearch

/- Enumerate without replacement. The continuation receives the chosen
   labels in cyclic order. Even the minimum possible remaining sum must
   fit the current budget. -/
def scan : ℕ → ℤ → List ℤ → (List ℤ → Bool) → Bool
  | 0, s, _, test => if s = 0 then test [] else true
  | k+1, s, pool, test =>
    pool.all fun x =>
      if x + 3*(k : ℤ) ≤ s then
        scan k (s-x) (pool.erase x) (fun rest => test (x::rest))
      else true

lemma min_sum (l : List ℤ) (hl : ∀ x ∈ l, 3 ≤ x) :
    3 * (l.length : ℤ) ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x t ih =>
    obtain ⟨hx,ht⟩ := List.forall_mem_cons.mp hl
    specialize ih ht
    rw [List.length_cons,List.sum_cons]
    omega

lemma scan_sound (l : List ℤ) (pool : List ℤ) (test : List ℤ → Bool)
    (hn : l.Nodup) (hl : ∀ x ∈ l, 3 ≤ x) (hp : l ⊆ pool)
    (ok : scan l.length l.sum pool test = true) : test l = true := by
  induction l generalizing pool test with
  | nil => simpa [scan] using ok
  | cons x t ih =>
    obtain ⟨hx,ht⟩ := List.forall_mem_cons.mp hl
    obtain ⟨hne,hnd⟩ := List.nodup_cons.mp hn
    rw [List.length_cons,List.sum_cons,scan] at ok
    have h := List.all_eq_true.mp ok x (hp List.mem_cons_self)
    have hle := add_le_add_right (min_sum t ht) x
    rw [if_pos hle,add_sub_cancel_left] at h
    refine ih (pool.erase x) (fun rest => test (x::rest)) hnd ht ?_ h
    intro y hy
    have hxy : y ≠ x := fun e => hne (e ▸ hy)
    exact (List.mem_erase_of_ne hxy).mpr (hp (List.mem_cons_of_mem x hy))

def pool : List ℤ := [3,4,5,6,7,8,9,10,11,12,13,14]

lemma mem_pool (x : ℤ) (hl : 3 ≤ x) (hu : x ≤ 14) : x ∈ pool := by
  simp only [pool,List.mem_cons,List.not_mem_nil,or_false]
  omega

def reject : List ℤ → Bool
  | [a,b,c,d,e,f] => decide (¬ [a,b,c,d,e,f,a+b,b+c,c+d,d+e,e+f,f+a].Nodup)
  | _ => false

set_option maxHeartbeats 5000000 in
theorem all_rejected : scan 6 34 pool reject = true := by decide +kernel

end CycleSearch

open CycleSearch in
theorem no_cycle_three (a b c d e f : ℤ)
    (h : [a,b,c,d,e,f,a+b,b+c,c+d,d+e,e+f,f+a].Nodup)
    (lo : ∀ x ∈ [a,b,c,d,e,f,a+b,b+c,c+d,d+e,e+f,f+a], 3 ≤ x ∧ x ≤ 14)
    (hs : a+b+c+d+e+f = 34) : False := by
  have hn : [a,b,c,d,e,f].Nodup :=
    List.Nodup.of_append_left (l₂ := [a+b,b+c,c+d,d+e,e+f,f+a]) h
  have hb (x : ℤ) (hx : x ∈ [a,b,c,d,e,f]) : 3 ≤ x ∧ x ≤ 14 :=
    lo x (List.mem_append_left [a+b,b+c,c+d,d+e,e+f,f+a] hx)
  have hsum : [a,b,c,d,e,f].sum = 34 := by
    simp only [List.sum_cons,List.sum_nil]
    omega
  have hy := scan_sound [a,b,c,d,e,f] pool reject hn
    (fun x hx => (hb x hx).1) (fun {x} hx => mem_pool x (hb x hx).1 (hb x hx).2)
    (by rw [hsum]; exact all_rejected)
  exact of_decide_eq_true hy h

end NumberCube
