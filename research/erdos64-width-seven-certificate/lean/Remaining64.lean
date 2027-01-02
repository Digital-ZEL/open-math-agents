import Fifth64
namespace Remaining64
open Bundle64 Joined64 Link64 Policy Trace64 Targets
set_option maxRecDepth 65536
set_option maxHeartbeats 16000000

def activeKey (k : Key) : Bool :=
  let r := (Codec64.parse k).rows
  (List.finRange r.length).any fun j => (r.get j).active

structure Row (k : Key) where
  edges : List (Raw64.Move × Ticket)
  paths : List (Audit64.Path (Codec64.parse k).rows)

abbrev Evidence := (k : Key) → Row k

def verify (k : Key) (next : List Key) (e : Row k) :=
  activeKey k && Quick64.row (Codec64.parse k).rows (e.edges.map Prod.fst) e.paths &&
    test k next e.edges

abbrev Page := List Key × Evidence

def keys : List Page → Nat → List Key
  | [], _ => []
  | a::_, 0 => a.1
  | _::xs, i+1 => keys xs i

def check : List Page → Bool
  | [] => true
  | a::xs => a.1.all (fun k => verify k (keys xs 0) (a.2 k)) && check xs

theorem sound (xs : List Page) (h : check xs = true) (i : Nat) (k : Key)
    (mem : k ∈ keys xs i) : activeKey k = true ∧ ready k (keys xs (i+1)) := by
  induction xs generalizing i with
  | nil => simp [keys] at mem
  | cons a xs ih =>
    rw [check,Bool.and_eq_true] at h
    cases i with
    | zero =>
      obtain ⟨both,edge⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp h.1 k mem)
      obtain ⟨act,cov⟩ := Bool.and_eq_true_iff.mp both
      exact ⟨act,bundle k _ (a.2 k).edges (a.2 k).paths cov edge⟩
    | succ i => exact ih h.2 i mem

def levels (xs : List Page) : Layers
  | 0 => keys0
  | 1 => keys1
  | 2 => keys2
  | 3 => keys3
  | 4 => keys4
  | i+5 => keys xs i

theorem fronts : keys1.all activeKey = true ∧ keys2.all activeKey = true ∧
    keys3.all activeKey = true ∧ keys4.all activeKey = true := by decide +kernel

theorem verified {V : Type} [Fintype V] [Nonempty V] (E : Rel V) (G : Policy.Graph E)
    (degree : ∀ u, num (E u) = 3) {n : Nat} (bags : Fin n → Finset V)
    (d : Bags.Decomp E 7 n bags) (data : Evidence) (rest : List Page)
    (pass : check ((keys5,data)::rest) = true) : ¬ avoids E := by
  let xs := (keys5,data)::rest
  apply Bundle64.verified E G degree bags d (levels xs) (by change [] ∈ keys0; decide)
  · intro i k mem nz
    have live : activeKey k = true := by
      match i with
      | 0 => exact (nz rfl).elim
      | 1 => exact List.all_eq_true.mp fronts.1 k mem
      | 2 => exact List.all_eq_true.mp fronts.2.1 k mem
      | 3 => exact List.all_eq_true.mp fronts.2.2.1 k mem
      | 4 => exact List.all_eq_true.mp fronts.2.2.2 k mem
      | i+5 => exact (sound xs pass i k mem).1
    obtain ⟨j,_,act⟩ := List.any_eq_true.mp live
    exact ⟨j,act⟩
  · intro i k mem
    match i with
    | 0 => exact step0 k mem
    | 1 => exact step1 k mem
    | 2 => exact step2 k mem
    | 3 => exact step3 k mem
    | 4 => exact step4 k mem
    | i+5 => exact (sound xs pass i k mem).2
end Remaining64
