import OMAStatements.S_mse_5011086

-- Catalog formulation by @Genbox. MSE 5011086, Tankut Beygu.
/- First-hit odd Collatz chains, inspired by MSE 5011086.
   A list of exponents is in forward order. Each exponent counts all
   divisions by two after one 3x+1 operation. The empty list starts at 1. -/
namespace OddChain

def Path : ℕ → List ℕ → Prop
  | n, [] => n = 1
  | n, e::es => Odd n ∧ 1 < n ∧ 0 < e ∧
      ∃ y : ℕ, 3*n+1 = 2^e*y ∧ Path y es

def offset : List ℕ → ℕ
  | [] => 0
  | e::es => 3^es.length + 2^e * offset es

def equation (n : ℕ) (es : List ℕ) : Prop :=
  3^es.length * n + offset es = 2^es.sum

def allowed (es : List ℕ) : Prop :=
  (∀ e ∈ es, 0 < e) ∧ es.getLast? ≠ some 2

lemma splitEquation (n e : ℕ) (es : List ℕ) :
    equation n (e::es) ↔ ∃ y, 3*n+1 = 2^e * y ∧ equation y es := by
  unfold equation
  rw [List.length_cons, List.sum_cons, offset, pow_succ 3 es.length, pow_add 2 e es.sum]
  rw [show 3^es.length * 3 * n + (3^es.length + 2^e * offset es) =
        3^es.length * (3*n+1) + 2^e * offset es by ring]
  constructor
  · intro h
    have hdiv : 2^e ∣ 3^es.length * (3*n+1) := by
      apply (Nat.dvd_add_iff_left (dvd_mul_right (2^e) (offset es))).mpr
      rw [h]
      exact dvd_mul_right _ _
    have cp : Nat.Coprime (2^e) (3^es.length) :=
      Nat.Coprime.pow e es.length (by decide)
    obtain ⟨y,hy⟩ := cp.dvd_of_dvd_mul_left hdiv
    refine ⟨y,hy,Nat.mul_left_cancel (Nat.two_pow_pos e) ?_⟩
    rw [hy] at h
    calc
      _ = 3^es.length * (2^e*y) + 2^e * offset es := by ring
      _ = _ := h
  · rintro ⟨y,hy,h⟩
    rw [hy,← h]
    ring

lemma pathOdd {n : ℕ} {es : List ℕ} (h : Path n es) : Odd n := by
  cases es with
  | nil => rw [Path] at h; rw [h]; exact ⟨0,rfl⟩
  | cons e es => rw [Path] at h; exact h.1

lemma stepOdd {n e y : ℕ} (he : 0 < e) (h : 3*n+1 = 2^e*y) : Odd n := by
  cases e with
  | zero => omega
  | succ t =>
    rw [pow_succ] at h
    have hh : 3*n+1 = 2*(2^t*y) := by rw [h]; ring
    rw [Nat.odd_iff]
    omega

lemma terminal (n e : ℕ) (he : 0 < e) (es : List ℕ) (y : ℕ)
    (hy : 3*n+1 = 2^e*y) (hp : Path y es) (ht : es.getLast? ≠ some 2) :
    1 < n ↔ (e::es).getLast? ≠ some 2 := by
  have hn := stepOdd he hy
  rw [Nat.odd_iff] at hn
  cases es with
  | nil =>
    rw [Path] at hp
    rw [hp,mul_one] at hy
    have t : n=1 ↔ e=2 := by
      constructor
      · intro h
        apply (Nat.pow_right_inj (by decide : 1 < (2:ℕ))).mp
        rw [← hy,h]
      · intro h
        rw [h] at hy
        norm_num at hy
        omega
    simp only [List.getLast?_singleton,ne_eq,Option.some.injEq]
    omega
  | cons f fs =>
    rw [List.getLast?_cons_of_ne_nil (by simp)]
    rw [Path] at hp
    have hy3 : 3 ≤ y := by
      have ho := hp.1
      rw [Nat.odd_iff] at ho
      have := hp.2.1
      omega
    have h2 : 2 ≤ 2^e := Nat.pow_le_pow_right (by decide : 0 < (2:ℕ)) he
    have hx : 6 ≤ 2^e*y := Nat.mul_le_mul h2 hy3
    have hn1 : 1 < n := by omega
    exact ⟨fun _ => ht,fun _ => hn1⟩

theorem classify (n : ℕ) (es : List ℕ) :
    Path n es ↔ allowed es ∧ equation n es := by
  induction es generalizing n with
  | nil => simp [Path,allowed,equation,offset]
  | cons e es ih =>
    rw [Path,splitEquation]
    constructor
    · rintro ⟨_,hn,he,y,hy,hp⟩
      obtain ⟨ha,hq⟩ := (ih y).mp hp
      exact ⟨⟨List.forall_mem_cons.mpr ⟨he,ha.1⟩,
        (terminal n e he es y hy hp ha.2).mp hn⟩,y,hy,hq⟩
    · rintro ⟨⟨hall,last⟩,y,hy,hq⟩
      obtain ⟨he,ht⟩ := List.forall_mem_cons.mp hall
      have hl : es.getLast? ≠ some 2 := by
        by_cases z : es = []
        · simp [z]
        rw [List.getLast?_cons_of_ne_nil z] at last
        exact last
      have hp := (ih y).mpr ⟨⟨ht,hl⟩,hq⟩
      exact ⟨stepOdd he hy,(terminal n e he es y hy hp hl).mpr last,he,y,hy,hp⟩

def start (es : List ℕ) : ℕ := (2^es.sum - offset es) / 3^es.length

theorem generator (es : List ℕ) (n : ℕ) :
    Path n es ↔ allowed es ∧ offset es ≤ 2^es.sum ∧
      3^es.length ∣ (2^es.sum - offset es) ∧ n = start es := by
  rw [classify,equation,start]
  have hp : 0 < 3^es.length := Nat.pow_pos (by decide)
  constructor
  · rintro ⟨ha,h⟩
    have hs : 2^es.sum - offset es = 3^es.length*n := by omega
    exact ⟨ha,by omega,⟨n,hs⟩,Nat.eq_div_of_mul_eq_right hp.ne' hs.symm⟩
  · rintro ⟨ha,hle,hd,rfl⟩
    exact ⟨ha,by rw [Nat.mul_div_cancel' hd,Nat.sub_add_cancel hle]⟩

lemma four_rem (j : ℕ) : 4^j % 3 = 1 := by
  rw [Nat.pow_mod]; norm_num

/-- The exact one-step formula from the catalog. -/
theorem one_step : ∀ n : ℕ, 1 < n →
    ((∃ k : ℕ, 3*n + 1 = 2^k) ↔
    (∃ j : ℕ, 1 < j ∧ n = (4^j - 1) / 3)) := by
  intro n hn
  constructor
  · rintro ⟨k,hk⟩
    have hp : 2^(2*(k/2)) = 4^(k/2) := by rw [pow_mul]; rfl
    have he : k = 2*(k/2) := by
      by_contra h
      have ho : 2^k = 4^(k/2)*2 := by rw [← hp,← pow_succ]; congr 1; omega
      have := four_rem (k/2)
      omega
    have ht : 3*n+1 = 4^(k/2) := hk.trans ((congrArg (fun b : ℕ => 2^b) he).trans hp)
    refine ⟨k/2,?_,by omega⟩
    by_contra hh
    have := Nat.pow_le_pow_right (by decide : 0 < (4:ℕ)) (show k/2 ≤ 1 by omega)
    norm_num at this
    omega
  · rintro ⟨j,_,hj⟩
    refine ⟨2*j,?_⟩
    rw [pow_mul,show 2^2=(4:ℕ) by decide]
    have := four_rem j
    omega

theorem results :
    (∀ es n, Path n es ↔ allowed es ∧ offset es ≤ 2^es.sum ∧
      3^es.length ∣ (2^es.sum - offset es) ∧ n = start es) ∧
    (∀ n : ℕ, 1 < n → ((∃ k : ℕ, 3*n + 1 = 2^k) ↔
      (∃ j : ℕ, 1 < j ∧ n = (4^j - 1) / 3))) :=
  ⟨generator, one_step⟩
end OddChain

theorem OMA.solution : type_of% @OMA.S_mse_5011086.main := OddChain.one_step
