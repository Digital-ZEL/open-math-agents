namespace ThreeCopies

-- Both paths from the hub meet distinct poles.
-- Compare the routed length to the three segments in the copy cycle.
theorem transfer (a b l j w c : Nat)
    (_hw : w ≤ j) (_hj : j ≤ l) :
    (a+(l-j)+c+(j-w)+b : Int) + 2*w =
      (a+b+w : Int) + l + c ∧
    (a+(l-j)+c+(j-w)+b : Int) + 2*w + (2*(j:Int)-l) =
      (a+b+w : Int) + 2*j + c := by
  omega

theorem deficit (p m h x y z : Int) (goal : 2*m+40*h=p)
    (lx : m ≤ x) (ly : m ≤ y) (ux : x ≤ m+7*h) (uy : y ≤ m+7*h)
    (lz : -h ≤ z) (uz : z ≤ 8*h) :
    18*h ≤ p-(x+y+z) ∧ p-(x+y+z) ≤ 41*h := by omega

theorem certificate :
    (∀ a b l j w c : Nat, w ≤ j → j ≤ l → 
      (a+(l-j)+c+(j-w)+b : Int) + 2*w =
      (a+b+w : Int) + l + c ∧
      (a+(l-j)+c+(j-w)+b : Int) + 2*w + (2*(j:Int)-l) =
      (a+b+w : Int) + 2*j + c) ∧
    (∀ p m h x y z : Int, 2*m+40*h=p → m ≤ x → m ≤ y →
      x ≤ m+7*h → y ≤ m+7*h → -h ≤ z → z ≤ 8*h →
      18*h ≤ p-(x+y+z) ∧ p-(x+y+z) ≤ 41*h) :=
  ⟨transfer,deficit⟩
end ThreeCopies
#print axioms ThreeCopies.certificate
