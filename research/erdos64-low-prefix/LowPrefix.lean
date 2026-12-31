namespace LowPrefix

-- A connected prefix meets a component and misses its boundary.
-- Connectedness is expressed by crossing every cut it straddles.
def Linked {V : Type} (E : V → V → Prop) (P : V → Prop) : Prop :=
  ∀ U : V → Prop, (∃ x, P x ∧ U x) → (∃ y, P y ∧ ¬ U y) →
    ∃ x y, P x ∧ U x ∧ P y ∧ ¬ U y ∧ E x y

def Shield : Prop :=
  ∀ (V : Type) (E : V → V → Prop) (P U C Low : V → Prop),
    Linked E P → (∃ x, P x ∧ U x) →
    (∀ x, P x → Low x) → (∀ x, U x → Low x) → (∀ x, P x → ¬ C x) →
    (∀ x y, U x → E x y → ¬ U y → C y) →
    ((∀ x, P x → U x) → (∀ x y, P x → Low y → E x y → P y)) →
    ∀ x y, U x → Low y → E x y → C y → Linked E U → False

theorem shield : Shield := by
  intro V E P U C Low connected meet low ulow avoid boundary full x y ux ly xy cy cu
  have sub : ∀ v, P v → U v := by
    intro v pv
    apply Classical.byContradiction
    intro out
    obtain ⟨a,b,_,ua,pb,nb,ab⟩ := connected U meet ⟨v,pv,out⟩
    exact avoid b pb (boundary a b ua ab nb)
  have px : P x := by
    apply Classical.byContradiction
    intro nx
    obtain ⟨z,pz,uz⟩ := meet
    obtain ⟨a,b,_,pa,ub,nb,ab⟩ := cu P ⟨z,uz,pz⟩ ⟨x,ux,nx⟩
    -- A nongiant component consists entirely of low vertices.
    exact nb (full sub a b pa (ulow b ub) ab)
  exact avoid y (full sub x y px ly xy) cy

-- No all-low connected component can straddle a blocked region
-- with high-only external boundary. A new low cycle contact is impossible.
def Persistence : Prop :=
  ∀ (V : Type) (E : V → V → Prop) (Blocked U C Low : V → Prop),
    Linked E U → (∀ x, U x → Low x) → (∀ x, C x → ¬ Blocked x) →
    (∀ x y, Blocked x → E x y → Low y → Blocked y) →
    (∃ z, U z ∧ Blocked z) →
    ∀ x y, U x → C y → Low y → E x y → False

theorem persistence : Persistence := by
  intro V E B U C Low link ulow avoid closed meet x y ux cy ly xy
  apply avoid y cy
  apply closed x y _ xy ly
  apply Classical.byContradiction
  intro out
  obtain ⟨a,b,_,ba,ub,nb,ab⟩ := link B meet ⟨x,ux,out⟩
  exact nb (closed a b ba ab (ulow b ub))

theorem certificate : Shield ∧ Persistence ∧
    (∀ n b e loss : Nat, 100*b ≥ 95*n → 100*e ≤ n →
      100*loss ≤ n → 5*b+4*loss < 6*(b-2*e) ∨ n=0) := by
  exact ⟨shield, persistence, by intros; omega⟩
end LowPrefix
#print axioms LowPrefix.certificate
