namespace HubLegs

-- Each pair gives the old and new cost of a leg.
def delta : List (Int × Int) → Int
  | [] => 0
  | (a,b)::xs => b-a + delta xs

theorem combine (q : Int) (xs : List (Int × Int))
    (h : ∀ x ∈ xs, q ∣ x.2-x.1) : q ∣ delta xs := by
  induction xs with
  | nil => exact Int.dvd_zero q
  | cons x xs ih =>
    exact Int.dvd_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

-- F is the actual fixed cost. The possible unit lost to rounding is explicit.
theorem deficit (p f m h x y z : Int)
    (floor : 2*m+40*h ≤ p-f) (ceil : p-f ≤ 2*m+40*h+1)
    (lx : m ≤ x) (ly : m ≤ y) (ux : x ≤ m+7*h) (uy : y ≤ m+7*h)
    (lz : -h ≤ z) (uz : z ≤ 8*h) :
    18*h ≤ p-(f+x+y+z) ∧ p-(f+x+y+z) ≤ 41*h+1 := by omega

theorem certificate :
    (∀ (q : Int) (xs : List (Int × Int)),
      (∀ x ∈ xs, q ∣ x.2-x.1) → q ∣ delta xs) ∧
    (∀ p f m h x y z : Int, 2*m+40*h ≤ p-f → p-f ≤ 2*m+40*h+1 →
      m ≤ x → m ≤ y → x ≤ m+7*h → y ≤ m+7*h → -h ≤ z → z ≤ 8*h →
      18*h ≤ p-(f+x+y+z) ∧ p-(f+x+y+z) ≤ 41*h+1) :=
  ⟨combine, deficit⟩
end HubLegs
#print axioms HubLegs.certificate
