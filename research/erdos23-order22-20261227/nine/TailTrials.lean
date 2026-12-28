import Base9
import TailBound
open PrefixTree
def runTail (n a hi : ℕ) (z : Fin n) :=
  let sc := TailBound.screen z 36 hi a ninth
  let parents := enumerate a sc 8
  let out : Multiset Nat := ∑ P ∈ parents,
    ((grow P 8 a).filter (fun F => sc 9 F)).val.map mask
  (parents.card,out.card,out.sort (· ≤ ·))
