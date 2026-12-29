import Decisive

namespace AffineIdentity
set_option maxHeartbeats 1600000

/-- A box stores the least coefficient and the positive radix at each position.
    Position zero is the constant term. Subsequent positions are parameters. -/
abbrev Box := List (ℤ × ℤ)

def fits : Box → List ℤ → Prop
  | [], [] => True
  | (a,r)::bs, c::cs => a ≤ c ∧ c < a+r ∧ fits bs cs
  | _, _ => False

def dot : List ℤ → List ℤ → ℤ
  | c::cs, b::bs => c*b + dot cs bs
  | _, _ => 0

def weights : Box → List ℤ
  | [] => []
  | (_,r)::bs => 1 :: (weights bs).map (r * ·)

def unpack : Box → ℤ → List ℤ
  | [], _ => []
  | (a,r)::bs, z => (a+(z-a)%r) :: unpack bs ((z-a)/r)

private theorem scale (cs bs : List ℤ) (r : ℤ) :
    dot cs (bs.map (r * ·)) = r * dot cs bs := by
  induction cs generalizing bs with
  | nil => simp [dot]
  | cons c cs ih =>
      cases bs with
      | nil => simp [dot]
      | cons b bs => simp only [List.map_cons,dot,ih]; ring

theorem unpack_dot {B : Box} {cs : List ℤ} (h : fits B cs) :
    unpack B (dot cs (weights B)) = cs := by
  induction B generalizing cs with
  | nil => cases cs <;> simp_all [fits,unpack]
  | cons p bs ih =>
      obtain ⟨a,r⟩ := p
      cases cs with
      | nil => simp [fits] at h
      | cons c cs =>
          simp only [fits] at h
          have l : 0 ≤ c-a := by omega
          have u : c-a < r := by omega
          simp only [weights,dot,scale,mul_one,unpack]
          rw [show c+r*dot cs (weights bs)-a=c-a+r*dot cs (weights bs) by omega,
              Int.add_mul_emod_self_left, Int.add_mul_ediv_left _ _ (by omega),
              Int.emod_eq_of_lt l u, Int.ediv_eq_zero_of_lt l u, zero_add, ih h.2.2]
          simp

/-- A parameter x may have any dimension. Its affine evaluation vector includes
    a leading one. Each shifted endpoint must have coefficients inside B. -/
def InBox {α : Type} (B : Box) (v : α → List ℤ) (f : α → ℤ) : Prop :=
  ∃ cs, fits B cs ∧ ∀ x, f x = dot cs (v x)

theorem radix {α : Type} (R : List (Row α)) (D : List ℤ) (B : Box)
    (v : α → List ℤ) (s : α) (special : v s = weights B)
    (pos : ∀ d ∈ D, 0 < d) (incl : ∀ p ∈ R, p.step ∈ D)
    (bounds : ∀ p ∈ R, ∀ i : ℤ, 0 ≤ i → i ≤ D.sum-p.step →
      InBox B v (fun x => p.start x+i) ∧ InBox B v (fun x => stop p x+i)) :
    (∀ f, value R s f = 0) ↔ (∀ x f, value R x f = 0) := by
  apply decisive R D s pos incl
  intro x
  refine ⟨fun z => dot (unpack B z) (v x), ?_⟩
  intro p hp i li hi
  have eq := List.sum_erase (incl p hp)
  obtain ⟨⟨a,ha,ea⟩,⟨b,hb,eb⟩⟩ := bounds p hp i li (by omega)
  dsimp only at ea eb ⊢
  rw [ea s,eb s,special,unpack_dot ha,unpack_dot hb,ea x,eb x]
  exact ⟨rfl,rfl⟩

end AffineIdentity
