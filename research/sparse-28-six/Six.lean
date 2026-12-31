import Std

namespace Six

/- Arithmetic for the 123-edge search. Enumeration and graph reductions are external. -/
theorem fullNeighbor (f q b : Nat) (total : q + f ≤ 7)
    (internal : b + 1 ≤ f) : b < 9 - q := by omega

theorem marked (r k : Nat) (ordered : k ≤ r) (disjoint : r+k ≤ 6)
    (large : 4 ≤ r) :
    (r = 4 ∧ k = 0) ∨ (r = 4 ∧ k = 1) ∨ (r = 4 ∧ k = 2) ∨
    (r = 5 ∧ k = 0) ∨ (r = 5 ∧ k = 1) ∨ (r = 6 ∧ k = 0) := by omega

theorem notOne (b c : Nat) (degree : 2*b + c = 48)
    (one : c ≤ 22) (mantel : b ≤ 9) : False := by omega

theorem accounting (r k z a b e cross : Nat) (deficit : r+k+z = 6)
    (outside : 2*e + a + b + z = 90) (left : a + cross + r = 64)
    (right : b + cross + k = 64) :
    cross = 16 + z + e ∧ a + e = 42 + k ∧ b + e = 42 + r := by omega

theorem cheapest (total sixth seventh eighth cross e z : Nat)
    (low : total ≥ 16) (sorted : total ≤ 6 * sixth)
    (tail : sixth ≤ seventh ∧ seventh ≤ eighth)
    (sum : total + seventh + eighth = cross) (id : cross = 16 + z + e) :
    22 ≤ cross ∧ 6 ≤ z + e := by omega

theorem residual (s c : Nat) (incidences : c + 81 = 123 + s)
    (cap : s ≤ 3) : 42 ≤ c ∧ c ≤ 45 := by omega

/- General complement and optimization identities for even order. -/
theorem complement (left right across deltaSum total capacity : Nat)
    (edges : left + right + across = total)
    (degrees : 2*left + across + deltaSum = capacity) :
    right + capacity = left + deltaSum + total := by omega

theorem oppositeMinimum (a b costsA costsB fixedOffset : Nat)
    (ha : a + fixedOffset = costsA) (hb : b + fixedOffset = costsB)
    (minimized : costsA ≤ costsB) : a ≤ b := by omega

theorem fourteen (e d other across : Nat)
    (edges : e + other + across = 123)
    (degrees : 2*e + across + d = 126)
    (floor : 16 ≤ other) : 19 ≤ e + d := by omega

theorem thirteen (e d across outside : Nat)
    (degrees : 2*e + across + d = 117) (all : d + outside = 6)
    (extensions : 15*19 ≤ 15*(e+d) + across + outside) :
    13 ≤ e + d := by omega

theorem twelve (e across : Nat)
    (degrees : 2*e + across = 108)
    (extensions : 16*13 ≤ 16*e + across + 6) : 7 ≤ e := by omega

theorem twoDeficient (q s : Nat) (sum : q+s = 6) (a : q ≤ 3)
    (b : s ≤ 3) : q = 3 ∧ s = 3 := by omega

theorem noSix (a b c : Nat) (wa : a+6 ≤ 10) (wb : b+6 ≤ 10)
    (wc : c+6 ≤ 10) (floor : 13 ≤ a+b+c) : False := by omega

theorem noSeven (a b : Nat) (wa : a+7 ≤ 10) (wb : b+7 ≤ 10)
    (floor : 7 ≤ a+b) : False := by omega

theorem uniqueLow (a b c : Nat) (wa : a ≤ 2) (wb : b ≤ 2)
    (edge : c ≤ 1) (floor : 7 ≤ a+b+c) : False := by omega

theorem noEight (a b c d : Nat) (wa : a+8 ≤ 10) (wb : b ≤ 5)
    (wc : c ≤ 5) (wd : d ≤ 5) (floor : 19 ≤ a+b+c+d) : False := by omega

theorem balanced (w : Nat) (column : w ≤ 5)
    (sum : 80 ≤ w + 15 * 5) : w = 5 := by omega

theorem pigeonhole (a b c d : Nat) (sum : a+b+c+d = 10) :
    3 ≤ a ∨ 3 ≤ b ∨ 3 ≤ c ∨ 3 ≤ d := by omega

#print axioms fullNeighbor
#print axioms marked
#print axioms notOne
#print axioms accounting
#print axioms cheapest
#print axioms residual
#print axioms complement
#print axioms oppositeMinimum
#print axioms fourteen
#print axioms thirteen
#print axioms twelve
#print axioms twoDeficient
#print axioms noSix
#print axioms noSeven
#print axioms uniqueLow
#print axioms noEight
#print axioms balanced
#print axioms pigeonhole


/- L = low, t = twos, h = threes, empty counts the zero supports in L. -/
theorem weightBound (p low t h empty W : Nat) (many : 22 ≤ p)
    (sum : low+t+h = p) (weights : W+low+empty = 2*p+h)
    (small : 1 ≤ low) (high : h ≤ 10)
    (neighbors : 0 < h → 6 ≤ low)
    (floor13 : 13 ≤ h+t → h ≤ 5) (floor12 : 12 ≤ h+t → h ≤ 6) :
    W < 2*p := by omega

theorem fourPoints (low t h empty : Nat)
    (sum : low+t+h = 24) (weights : 40+low+empty = 48+h)
    (labels : 14 ≤ low+empty) (contacts : 12 ≤ h+t)
    (floor13 : 13 ≤ h+t → h ≤ 5) (floor12 : 12 ≤ h+t → h ≤ 6) :
    low = 12 ∧ h = 6 ∧ t = 6 := by omega

theorem fivePoints (low t h empty W : Nat)
    (sum : low+t+h = 23) (weights : W+low+empty = 46+h)
    (incidence : W = 43 ∨ W = 44) (forced : 8 ≤ low)
    (high : h ≤ 10) (ten : h = 10 → t = 0)
    (floor13 : 13 ≤ h+t → h ≤ 5) (floor12 : 12 ≤ h+t → h ≤ 6)
    (triples : empty = 0 → h ≤ 7) :
    W = 43 ∧ low = 8 ∧ empty = 0 ∧ h = 5 ∧ t = 10 := by omega

theorem fiveFinal (u links e : Nat)
    (low : 30 + u + links = 64) (twos : 2*e + links + u = 76)
    (nine : 10*19 ≤ 8*e) : False := by omega

theorem sixPoints (low t h empty : Nat)
    (sum : low+t+h = 22) (weights : 42+low+empty = 44+h)
    (zero : 1 ≤ empty ∧ empty ≤ low) (high : h ≤ 10) (ten : h = 10 → t = 0)
    (neighbors : 0 < h → 6 ≤ low)
    (floor13 : 13 ≤ h+t → h ≤ 5) (floor12 : 12 ≤ h+t → h ≤ 6)
    (nine : h = 5 → t ≤ 10) :
    h = 0 ∧ low = 1 ∧ empty = 1 ∧ t = 21 := by omega

theorem nineOfEleven (e : Nat) (average : 55*19 ≤ 36*e) : 55 < 2*e := by omega

#print axioms weightBound
#print axioms fourPoints
#print axioms fivePoints
#print axioms fiveFinal
#print axioms sixPoints
#print axioms nineOfEleven

theorem noTwoZero (W p heavy empty : Nat)
    (weights : W + empty = p + heavy) (many : 30 ≤ W)
    (size : p ≤ 25) (cap : heavy ≤ 10) (zero : 7 ≤ empty) : False := by omega

theorem twoOneFive (W b d heavy empty : Nat) (weights : W + empty = 23 + heavy)
    (count : W + 2*b + d = 46) (cap : heavy ≤ 10) (deg : d ≤ 4)
    (star : d = 4 → b = 4) (bound : b ≤ 6) :
    b = 6 ∨ (b = 5 ∧ d = 3 ∧ heavy = 10) := by omega

theorem twoOneSix (W b heavy empty : Nat) (weights : W + empty = 22 + heavy)
    (count : W + 2*b = 48) (cap : heavy ≤ 10) : 8 ≤ b := by omega

#print axioms noTwoZero
#print axioms twoOneFive
#print axioms twoOneSix

/- A small explicit graph where complement optimization improves the result. -/
def sampleGraph : List Nat := [208, 208, 224, 224, 35, 28, 15, 15]
def labels := List.range 8
def weight (s : Nat) := (labels.filter fun i => s.testBit i).length
def cost (s : Nat) := ((labels.filter fun i => s.testBit i).map fun i =>
  (labels.filter fun j => decide (i < j) && s.testBit j && (sampleGraph[i]?.getD 0).testBit j).length).sum
def isolates (s i : Nat) := s.testBit i && ((s &&& sampleGraph[i]?.getD 0) == 0)
def valid : Bool := sampleGraph.length == 8 && (sampleGraph.map weight).sum == 26 &&
  (sampleGraph[4]?.getD 0).testBit 5 && labels.all fun i =>
  let a := sampleGraph[i]?.getD 0
  a < 256 && !(a.testBit i) && labels.all fun j =>
    let b := sampleGraph[j]?.getD 0
    (a.testBit j == b.testBit i) && (!(a.testBit j) || (a &&& b) == 0)

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
theorem small : valid = true ∧ weight 43 = 4 ∧ cost 43 = 1 ∧
    isolates (255 - 43) 4 = true ∧
    ((List.range 256).all fun s =>
      !(weight s == 4 && (isolates s 4 || isolates s 5)) || decide (2 ≤ cost s)) = true := by
  decide +kernel
#print axioms small
end Six
