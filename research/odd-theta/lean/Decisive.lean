import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.Ring

/- A single separating assignment detects every identity among finite
   affine arithmetic progressions. The underlying parameter space is arbitrary.
   A signed coefficient allows multiplicities and both sides of an equality. -/
namespace AffineIdentity
open Finset
set_option maxHeartbeats 1200000

def delta (d : ℤ) (f : ℤ → ℤ) (z : ℤ) := f z - f (z+d)

def prefixSum (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) (z : ℤ) : ℤ :=
  if z < 0 then 0 else f z + prefixSum d hd f (z-d)
termination_by (z+1).toNat
decreasing_by omega

private theorem forward (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) (z : ℤ) :
    prefixSum d hd f z - prefixSum d hd f (z-d) = if z < 0 then 0 else f z := by
  rw [prefixSum]
  split
  · rw [prefixSum, if_pos (by omega)]
    omega
  · omega

theorem onto (d : ℤ) (hd : 0 < d) (f : ℤ → ℤ) : ∃ g, delta d g = f := by
  let r (z : ℤ) := f (-z-1)
  refine ⟨fun z => prefixSum d hd r (-z-1) - prefixSum d hd f (z-d), ?_⟩
  funext z
  have a := forward d hd f z
  have b := forward d hd r (-z-1)
  have e : r (-z-1) = f z := by simp only [r,show -(-z-1)-1 = z by omega]
  rw [e] at b
  simp only [delta,show -(z+d)-1 = -z-1-d by omega,show z+d-d=z by omega]
  split at a <;> split at b <;> omega

def clearSteps : List ℤ → (ℤ → ℤ) → ℤ → ℤ
  | [], f => f
  | d::ds, f => delta d (clearSteps ds f)

private theorem clear_onto (D : List ℤ) (pos : ∀ d ∈ D, 0 < d) (f : ℤ → ℤ) :
    ∃ g, clearSteps D g = f := by
  induction D generalizing f with
  | nil => exact ⟨f,rfl⟩
  | cons d ds ih =>
      obtain ⟨g,hg⟩ := onto d (pos d (by simp)) f
      obtain ⟨w,hw⟩ := ih (fun s hs => pos s (by simp [hs])) g
      exact ⟨w,by rw [clearSteps,hw,hg]⟩

private theorem remove (D : List ℤ) (d : ℤ) (hd : d ∈ D) (f : ℤ → ℤ) :
    clearSteps D f = delta d (clearSteps (D.erase d) f) := by
  induction D with
  | nil => simp at hd
  | cons e es ih =>
      by_cases h : e = d
      · subst e
        simp [clearSteps]
      · have hh : d ∈ es := by simpa [Ne.symm h] using hd
        rw [List.erase_cons_tail (by simp [h]),clearSteps,clearSteps,ih hh]
        funext z
        simp only [delta,show z+e+d=z+d+e by omega]
        omega

private theorem congr_steps (D : List ℤ) (pos : ∀ d ∈ D, 0 < d)
    (f g : ℤ → ℤ) (a b : ℤ)
    (agree : ∀ i : ℤ, 0 ≤ i → i ≤ D.sum → f (a+i) = g (b+i)) :
    clearSteps D f a = clearSteps D g b := by
  induction D generalizing a b with
  | nil => simpa [clearSteps] using agree 0 (by omega) (by simp)
  | cons d ds ih =>
      have hp : 0 < d := pos d (by simp)
      have tail : ∀ e ∈ ds, 0 < e := fun e h => pos e (by simp [h])
      rw [List.sum_cons] at agree
      simp only [clearSteps,delta]
      rw [ih tail a b (fun i hi hi' => agree i hi (by omega))]
      have h' := ih tail (a+d) (b+d) (by
        intro i hi hi'
        rw [add_assoc,add_assoc]
        exact agree (d+i) (by omega) (by omega))
      rw [h']

variable {α : Type}

structure Row (α : Type) where
  start : α → ℤ
  length : α → ℕ
  step : ℤ
  weight : ℤ

def stop (p : Row α) (x : α) := p.start x + (p.length x : ℤ) * p.step

def testRow (p : Row α) (x : α) (f : ℤ → ℤ) :=
  p.weight * ∑ i ∈ range (p.length x), f (p.start x + (i : ℤ) * p.step)

private theorem telescope (p : Row α) (x : α) (f : ℤ → ℤ) :
    testRow p x (delta p.step f) = p.weight * (f (p.start x) - f (stop p x)) := by
  have h (m : ℕ) : ∑ i ∈ range m, delta p.step f (p.start x + (i : ℤ) * p.step) =
      f (p.start x) - f (p.start x + (m : ℤ)*p.step) := by
    induction m with
    | zero => simp
    | succ n ih =>
        rw [sum_range_succ,ih]
        simp only [delta,Nat.cast_succ,add_mul,one_mul,←add_assoc]
        omega
  exact congrArg (p.weight * ·) (h (p.length x))

def value (R : List (Row α)) (x : α) (f : ℤ → ℤ) :=
  (R.map (fun p => testRow p x f)).sum

def Separates (R : List (Row α)) (D : List ℤ) (s : α) : Prop :=
  ∀ x : α, ∃ decode : ℤ → ℤ, ∀ p ∈ R, ∀ i : ℤ, 0 ≤ i → i ≤ (D.erase p.step).sum →
    decode (p.start s + i) = p.start x + i ∧ decode (stop p s + i) = stop p x + i

private theorem transfer (R : List (Row α)) (D : List ℤ) (s x : α) (f : ℤ → ℤ)
    (pos : ∀ d ∈ D, 0 < d) (incl : ∀ p ∈ R, p.step ∈ D)
    (decode : ℤ → ℤ) (hd : ∀ p ∈ R, ∀ i : ℤ, 0 ≤ i → i ≤ (D.erase p.step).sum →
      decode (p.start s + i) = p.start x + i ∧ decode (stop p s + i) = stop p x + i) :
    value R s (clearSteps D (f ∘ decode)) = value R x (clearSteps D f) := by
  unfold value
  congr 1
  apply List.map_congr_left
  intro p hp
  rw [remove D p.step (incl p hp),remove D p.step (incl p hp) f,telescope,telescope]
  have pos' : ∀ d ∈ D.erase p.step, 0 < d :=
    fun d h => pos d (List.mem_of_mem_erase h)
  rw [congr_steps _ pos' (f ∘ decode) f (p.start s) (p.start x)
        (fun i h k => congrArg f (hd p hp i h k).1),
      congr_steps _ pos' (f ∘ decode) f (stop p s) (stop p x)
        (fun i h k => congrArg f (hd p hp i h k).2)]

/-- A single separating substitution suffices for equality with multiplicities.
    Test functions may in particular be the indicators of individual integers. -/
theorem decisive (R : List (Row α)) (D : List ℤ) (s : α)
    (pos : ∀ d ∈ D, 0 < d) (incl : ∀ p ∈ R, p.step ∈ D)
    (sep : Separates R D s) :
    (∀ f, value R s f = 0) ↔ (∀ x f, value R x f = 0) := by
  refine ⟨?_, fun h => h s⟩
  intro h x f
  obtain ⟨decode,hd⟩ := sep x
  obtain ⟨g,rfl⟩ := clear_onto D pos f
  rw [← transfer R D s x g pos incl decode hd]
  exact h _

end AffineIdentity
